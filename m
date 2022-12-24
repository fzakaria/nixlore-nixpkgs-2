From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-users-groups: update hashedPassword in /etc/shadow
Date: Sat, 24 Dec 2022 17:20:49 +0000
Message-ID: <207593.patch.9b6e1b6bf3a0@nixpkgs.nixlore.dev>
In-Reply-To: <207593@nixpkgs.nixlore.dev>
References: <207593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207593/commits/9b6e1b6bf3a046eae4383bfaf292213852a6b638
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 4368ec24ea9e..4852cd11f174 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -192,6 +192,7 @@ nscdInvalidate("group");
 
 # Generate a new /etc/passwd containing the declared users.
 my %usersOut;
+my %updatedUsers;
 foreach my $u (@{$spec->{users}}) {
     my $name = $u->{name};
 
@@ -240,6 +241,11 @@ foreach my $u (@{$spec->{users}}) {
         $u->{hashedPassword} = hashPassword($u->{password});
     }
 
+    # Keep the user data if we have a hashed password.
+    if (defined $u->{hashedPassword}) {
+        $updatedUsers{$name} = $u;
+    }
+
     if (!defined $u->{shell}) {
         if (defined $existing) {
             $u->{shell} = $existing->{shell};
@@ -286,6 +292,8 @@ foreach my $line (-f "/etc/shadow" ? read_file("/etc/shadow", { binmode => ":utf
     my ($name, $hashedPassword, @rest) = split(':', $line, -9);
     my $u = $usersOut{$name};;
     next if !defined $u;
+    # skip adding the user if we have updated data (will be added in the next loop).
+    next if defined $updatedUsers{$u->{name}};
     $hashedPassword = "!" if !$spec->{mutableUsers};
     $hashedPassword = $u->{hashedPassword} if defined $u->{hashedPassword} && !$spec->{mutableUsers}; # FIXME
     chomp $hashedPassword;
@@ -297,6 +305,8 @@ foreach my $u (values %usersOut) {
     next if defined $shadowSeen{$u->{name}};
     my $hashedPassword = "!";
     $hashedPassword = $u->{hashedPassword} if defined $u->{hashedPassword};
+    # Update the hashed password with the newest one.
+    $hashedPassword = $updatedUsers{$u->{name}}->{hashedPassword} if defined $updatedUsers{$u->{name}};
     # FIXME: set correct value for sp_lstchg.
     push @shadowNew, join(":", $u->{name}, $hashedPassword, "1::::::") . "\n";
 }
