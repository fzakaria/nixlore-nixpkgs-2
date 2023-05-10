From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] espanso: add version test
Date: Wed, 10 May 2023 12:20:31 +0000
Message-ID: <231062.patch.150be958553e@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062/commits/150be958553edaf4cf23c7c6c1f12bdd8be6ea34
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/espanso/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
index 8c43d9b919a2..811c7548caa7 100644
--- a/pkgs/applications/office/espanso/default.nix
+++ b/pkgs/applications/office/espanso/default.nix
@@ -23,6 +23,8 @@
 , IOKit
 , waylandSupport ? false
 , x11Support ? stdenv.isLinux
+, testers
+, espanso
 }:
 # espanso does not support building with both X11 and Wayland support at the same time
 assert stdenv.isLinux -> x11Support != waylandSupport;
@@ -104,6 +106,10 @@ rustPlatform.buildRustPackage rec {
       )}
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = espanso;
+  };
+
   meta = with lib; {
     description = "Cross-platform Text Expander written in Rust";
     homepage = "https://espanso.org";
