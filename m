From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust.toRustTarget: fix for windows
Date: Tue, 28 Sep 2021 06:29:20 +0000
Message-ID: <139697.patch.c9049f71ddac@nixpkgs.nixlore.dev>
In-Reply-To: <139697@nixpkgs.nixlore.dev>
References: <139697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139697/commits/c9049f71ddac49e4ed7c92d2a45cbe375c00ec4b
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change vendor from "w64" to "pc"
broken since 91718534f1f476a727b51a256c93885e57cf602d

(cherry picked from commit d89c29deb8ae6baa96443caa3857c2039b3ab86d)
---
 pkgs/development/compilers/rust/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index c90f689e21cc..b48791f11b7c 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -37,8 +37,11 @@
       "armv6l" = "arm";
       "armv5tel" = "armv5te";
     }.${cpu.name} or cpu.name;
+    vendor_ = platform.rustc.platform.vendor or {
+      "w64" = "pc";
+    }.${vendor.name} or vendor.name;
   in platform.rustc.config
-    or "${cpu_}-${vendor.name}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
+    or "${cpu_}-${vendor_}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
 
   # Returns the name of the rust target if it is standard, or the json file
   # containing the custom target spec.
