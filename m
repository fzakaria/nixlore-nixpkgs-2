From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dhcpcd: use dhcpcd as privsep user
Date: Fri, 26 Nov 2021 18:21:04 +0000
Message-ID: <147516.patch.0cb8669638ee@nixpkgs.nixlore.dev>
In-Reply-To: <147516@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516/commits/0cb8669638ee09c792f741455ae2cbbb4374fad5
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 6 +++---
 pkgs/tools/networking/dhcpcd/default.nix     | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 0c69caa64bba..61a8c13a70c6 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -214,11 +214,11 @@ in
           };
       };
 
-    users.users._dhcpcd = {
+    users.users.dhcpcd = {
       isSystemUser = true;
-      group = "_dhcpcd";
+      group = "dhcpcd";
     };
-    users.groups._dhcpcd = {};
+    users.groups.dhcpcd = {};
 
     environment.systemPackages = [ dhcpcd ];
 
diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
index 2f27956a7973..d60c87e51ff9 100644
--- a/pkgs/tools/networking/dhcpcd/default.nix
+++ b/pkgs/tools/networking/dhcpcd/default.nix
@@ -37,8 +37,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals enablePrivSep [
     "--enable-privsep"
     # dhcpcd disables privsep if it can't find the default user,
-    # so we explicitly specify the default.
-    "--privsepuser=_dhcpcd"
+    # so we explicitly specify a user.
+    "--privsepuser=dhcpcd"
   ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
