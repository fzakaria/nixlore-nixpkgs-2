From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rio: 0.0.7 -> 0.0.8
Date: Mon, 03 Jul 2023 17:56:11 +0000
Message-ID: <241319.patch.c689e7f7e1b4@nixpkgs.nixlore.dev>
In-Reply-To: <241319@nixpkgs.nixlore.dev>
References: <241319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241319/commits/c689e7f7e1b4dc905a5f204c0157965da983d7c9
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/applications/terminal-emulators/rio/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index d72a43507a3a..cf90923407ee 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -10,6 +10,7 @@
 , fontconfig
 , libGL
 , vulkan-loader
+, libxkbcommon
 
 , withX11 ? true
 , libX11
@@ -26,6 +27,7 @@ let
     (lib.getLib gcc-unwrapped)
     fontconfig
     libGL
+    libxkbcommon
     vulkan-loader
   ] ++ lib.optionals withX11 [
     libX11
@@ -39,16 +41,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rio";
-  version = "0.0.7";
+  version = "0.0.8";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     rev = "v${version}";
-    hash = "sha256-SiDYOhwuxksmIp7hvrA3TX1TFB4PsojnOa8FpYvi9q0=";
+    hash = "sha256-NonIMGBASbkbc5JsHKwfaZ9dGQt1f8+hFh/FFyIlIZs=";
   };
 
-  cargoHash = "sha256-A5hMJUHdewhMPcCZ3ogqhQLW7FAmXks8f8l5tTtyBac=";
+  cargoHash = "sha256-4IJJtLa25aZkFwkMYpnYyRQLeqoBwncgCjorF6Gx6pk=";
 
   nativeBuildInputs = [
     autoPatchelfHook
