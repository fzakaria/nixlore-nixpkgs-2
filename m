From: "Gurjeet Singh" <gurjeet@singh.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Vim: Added vim_darwin package for macOS
Date: Fri, 01 Jan 2021 10:00:20 +0000
Message-ID: <108109.patch.8efe526efb18@nixpkgs.nixlore.dev>
In-Reply-To: <108109@nixpkgs.nixlore.dev>
References: <108109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108109/commits/8efe526efb1810d6c92afd9eadf499f31368c3e2
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default Vim package does not have some advanced features like
python3, hence we need to use the vim_configurable package and customize
it to provide a fuller build of Vim on macOS.

If one were to use the vim_configurable package as is, the user does not
get the nice OS integration features like copy-pasting from system
clipboard.
---
 pkgs/top-level/all-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1a41f130c78..f969c7933058 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24695,6 +24695,20 @@ in
     gtk3 = if stdenv.isDarwin then gtk3-x11 else gtk3;
   });
 
+  vim_darwin = (vim_configurable.override {
+    config = {
+      vim = {
+        gui = "none";
+        darwin = true;
+      };
+    };
+  }).overrideAttrs (oldAttrs: rec {
+    pname = "vim_darwin";
+    meta = {
+      platforms = [ "x86_64-darwin" ];
+    };
+  });
+
   vimacs = callPackage ../applications/editors/vim/vimacs.nix { };
 
   vimv = callPackage ../tools/misc/vimv/default.nix { };
