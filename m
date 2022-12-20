From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xrootd.passthru.tests: only add test-runner for Linux
Date: Tue, 20 Dec 2022 06:41:37 +0000
Message-ID: <206969.patch.16516fa2a72f@nixpkgs.nixlore.dev>
In-Reply-To: <206969@nixpkgs.nixlore.dev>
References: <206969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206969/commits/16516fa2a72f9b0a90194bf6dd9c302a778e89fa
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xrootd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
index c6df60f2ee0f..0f32ae4ab714 100644
--- a/pkgs/tools/networking/xrootd/default.nix
+++ b/pkgs/tools/networking/xrootd/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "out" "dev" "man" ];
 
-  passthru.tests = lib.optionalAttrs enableTests {
+  passthru.tests = lib.optionalAttrs enableTests && stdenv.isLinux {
     test-runner = callPackage ./test-runner.nix { };
   };
 
