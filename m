From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] darwin.{cctools,ld64,libtapi}: remove and add to darwin-aliases
Date: Thu, 21 Sep 2023 22:35:24 +0000
Message-ID: <256590.patch.66a69158790c@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/66a69158790cc10f75634a3c0769138d836bf7d1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-aliases.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 78e29d9f1a59..1fc333501cf2 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -51,6 +51,13 @@ mapAliases ({
 
   builder = throw "'darwin.builder' has been changed and renamed to 'darwin.linux-builder'. The default ssh port is now 31022. Please update your configuration or override the port back to 22. See https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder"; # added 2023-07-06
 
+  ### C ###
+
+  cctools = pkgs.cctools; # added 2024-05-15
+  cctools-apple = pkgs.cctools; # added 2024-05-15
+  cctools-port = pkgs.cctools; # added 2024-05-15
+  cctools-llvm = self.binutils-unwrapped; # added 2024-05-15
+
   ### I ###
 
   insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # added 2024-04-04
@@ -58,6 +65,7 @@ mapAliases ({
   ### L ###
 
   libiconv = pkgs.libiconv; # 2024-03-27
+  libtapi = pkgs.libtapi; # added 2024-05-15
 
   ### O ###
 
