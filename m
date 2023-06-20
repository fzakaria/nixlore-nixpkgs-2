From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc: limit gcc12 isMips `--disable-libsanitizer` to abi=="gnu"
Date: Tue, 20 Jun 2023 07:19:07 +0000
Message-ID: <238716.patch.6c8b8bc2f1a2@nixpkgs.nixlore.dev>
In-Reply-To: <238716@nixpkgs.nixlore.dev>
References: <238716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238716/commits/6c8b8bc2f1a24fd23d290dc26814c121d35fd367
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 523c82577355..7d59eee55f25 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -246,7 +246,7 @@ let
     ]
     # On mips64-unknown-linux-gnu libsanitizer defines collide with
     # glibc's definitions and fail the build. It was fixed in gcc-13+.
-    ++ lib.optionals (targetPlatform.isMips && lib.versions.major version == "12") [
+    ++ lib.optionals (targetPlatform.isMips && targetPlatform.parsed.abi.name == "gnu" && lib.versions.major version == "12") [
       "--disable-libsanitizer"
     ]
   ;
