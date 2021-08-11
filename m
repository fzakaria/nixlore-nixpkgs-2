From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phosh: 0.12.1 -> 0.13.0
Date: Wed, 11 Aug 2021 23:53:45 +0000
Message-ID: <133562.patch.0e06ae79b539@nixpkgs.nixlore.dev>
In-Reply-To: <133562@nixpkgs.nixlore.dev>
References: <133562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133562/commits/0e06ae79b539ed28ac3f341626834d786452ee40
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/phosh/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 07b90c6f7216..34c8a930420e 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -13,6 +13,7 @@
 , gtk3
 , gnome
 , gcr
+, libgudev
 , pam
 , systemd
 , upower
@@ -37,7 +38,7 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "phosh";
-  version = "0.12.1";
+  version = "0.13.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -45,7 +46,7 @@ in stdenv.mkDerivation rec {
     owner = "Phosh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "048g5sp9jgfiwq6n8my4msm7wy3pdhbg0wxqxvps4m8qf8wa7ffq";
+    sha256 = "1rk6jca08vab92dyajg5ziv4wi5sn555schxacf6jr239g88vrwj";
   };
 
   nativeBuildInputs = [
@@ -57,6 +58,7 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    libgudev
     phoc
     libhandy
     libsecret
