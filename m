From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-firmware: 1.0.39 -> 1.0.41
Date: Tue, 02 Aug 2022 03:48:20 +0000
Message-ID: <184711.patch.d68e713dd7c6@nixpkgs.nixlore.dev>
In-Reply-To: <184711@nixpkgs.nixlore.dev>
References: <184711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184711/commits/d68e713dd7c63332a36e7c049ea2ccb71223ebac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/system76-firmware/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/system76-firmware/default.nix b/pkgs/os-specific/linux/firmware/system76-firmware/default.nix
index a019a6f79321..d9c39cc81d44 100644
--- a/pkgs/os-specific/linux/firmware/system76-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/system76-firmware/default.nix
@@ -2,13 +2,13 @@
 rustPlatform.buildRustPackage rec {
   pname = "system76-firmware";
   # Check Makefile when updating, make sure postInstall matches make install
-  version = "1.0.39";
+  version = "1.0.41";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = pname;
     rev = version;
-    sha256 = "sha256-nPHBL73hmvW9z5SQjmfu+ozMXxUEajNQxNtE/V9QwZ0=";
+    sha256 = "sha256-AsQc/iW89D+4kh1J79bmzJLvMZ+JFGtY8CgyBTwGwvg=";
   };
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [ "--workspace" ];
 
-  cargoSha256 = "sha256-BrzicLj7FbUqRG1BgQIRqh801tRQpRZkHSiX3ekAYqc=";
+  cargoSha256 = "sha256-M/kM4H7O2PqdLgeiu9qL1OlVJHlC625zWro3ANQ6qWc=";
 
   # Purposefully don't install systemd unit file, that's for NixOS
   postInstall = ''
