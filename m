From: =?utf-8?q?Do=C4=9Fu_Us?= <uspro@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geekbench_5: fix auto-patchelf libgcc_s
Date: Sun, 07 May 2023 14:17:59 +0000
Message-ID: <230529.patch.55d2a25aa4e7@nixpkgs.nixlore.dev>
In-Reply-To: <230529@nixpkgs.nixlore.dev>
References: <230529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230529/commits/55d2a25aa4e75fb3ffd48ae2c5ae9ab9e2d4ca5b
X-GitHub-Login: usdogu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/geekbench/5.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/geekbench/5.nix b/pkgs/tools/misc/geekbench/5.nix
index 1fc28f8c0216..1fe03e76d518 100644
--- a/pkgs/tools/misc/geekbench/5.nix
+++ b/pkgs/tools/misc/geekbench/5.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
 
+  buildInputs = [ stdenv.cc.cc.lib ];
+
   installPhase = ''
     runHook preInstall
 
