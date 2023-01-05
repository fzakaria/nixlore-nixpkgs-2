From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luajit: add powerpc64le-linux to badPlatforms
Date: Thu, 05 Jan 2023 08:58:14 +0000
Message-ID: <209141.patch.ffccd54afbd9@nixpkgs.nixlore.dev>
In-Reply-To: <209141@nixpkgs.nixlore.dev>
References: <209141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209141/commits/ffccd54afbd9a15670aca141b97f21806de4cae0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index d1211ce0a928..de5153d1cd8a 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -120,8 +120,10 @@ stdenv.mkDerivation rec {
     homepage = "https://luajit.org/";
     license = licenses.mit;
     platforms = platforms.linux ++ platforms.darwin;
-    # See https://github.com/LuaJIT/LuaJIT/issues/628
-    badPlatforms = [ "riscv64-linux" "riscv64-linux" ];
+    badPlatforms = [
+      "riscv64-linux" "riscv64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/628
+      "powerpc64le-linux"             # `#error "No support for PPC64"`
+    ];
     maintainers = with maintainers; [ thoughtpolice smironov vcunat lblasc ];
   } // extraMeta;
 }
