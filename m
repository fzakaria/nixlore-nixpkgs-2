From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] nixos/setup-etc: Use write_file instead of open
Date: Fri, 08 Apr 2022 12:26:26 +0000
Message-ID: <167863.patch.d2c8c99bf249@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/d2c8c99bf2498a16eff04e96c0e1e3df3a1de618
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 0f8f01e2b7b1..c0e467c0337e 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -183,5 +183,4 @@ write_file("/etc/.clean", { atomic => 1 }, map({ "$_\n" } sort @copied));
 # Create /etc/NIXOS tag if not exists.
 # When /etc is not on a persistent filesystem, it will be wiped after reboot,
 # so we need to check and re-create it during activation.
-open(my $TAG, ">>", "/etc/NIXOS") or die("Couldn't create /etc/NIXOS");
-close($TAG) or die ("Couldn't close /etc/NIXOS");
+write_file("/etc/NIXOS", { append => 1 }) or die("Couldn't create /etc/NIXOS");
