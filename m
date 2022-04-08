From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] nixos/setup-etc: Use return instead of next to exit function
Date: Fri, 08 Apr 2022 12:26:20 +0000
Message-ID: <167863.patch.b718eeca749c@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/b718eeca749caa807dd5111a616d3399325c3719
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove a substr warning that happened because of the `use warnings`
---
 nixos/modules/system/etc/setup-etc.pl | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index c6ab3b1a30fb..cc3fb2f83747 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -101,7 +101,15 @@ my @copied;
 
 sub make_symlinks {
     my $path_to_file = $_;
-    my $fn = substr($File::Find::name, length($etc) + 1) or next;
+
+    # This is needed to avoid a warning if we take the substr of the first
+    # directory, i.e., the /nix/store/.../etc itself
+    if (length($File::Find::name) == length($etc)) {
+        return;
+    }
+
+    # Strip away /nix/store/<hash>-etc/etc/ from filename
+    my $fn = substr($File::Find::name, length($etc) + 1) or return;
 
     # nixos-enter sets up /etc/resolv.conf as a bind mount, so skip it.
     if ($fn eq "resolv.conf" and $ENV{'IN_NIXOS_ENTER'}) {
