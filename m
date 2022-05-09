From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinaryWrapper: TEST DO NOT MERGE add cctools to deps
Date: Mon, 09 May 2022 23:40:45 +0000
Message-ID: <172257.patch.583084221706@nixpkgs.nixlore.dev>
In-Reply-To: <172257@nixpkgs.nixlore.dev>
References: <172257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172257/commits/583084221706cb9eeacc4a623f304a3a897cd7f9
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 786dcac3eea8..fc80a7292839 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -792,7 +792,8 @@ with pkgs;
       '';
     in
       makeSetupHook {
-        deps = [ dieHook cc ];
+        deps = [ dieHook ]
+          ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) darwin.cctools;
         substitutions.passthru.tests = callPackage ../test/make-binary-wrapper {
           makeBinaryWrapper = makeBinaryWrapper.override {
             sanitizers = (if stdenv.isDarwin && stdenv.isAarch64
