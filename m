From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] cosmopolitan: add checkPhase
Date: Tue, 29 Mar 2022 16:09:06 +0000
Message-ID: <166277.patch.6443507c122a@nixpkgs.nixlore.dev>
In-Reply-To: <166277@nixpkgs.nixlore.dev>
References: <166277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166277/commits/6443507c122a6b17397c8efecfea23c25024dc01
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cosmopolitan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
index 7e157728a24a..2af675ccad68 100644
--- a/pkgs/development/libraries/cosmopolitan/default.nix
+++ b/pkgs/development/libraries/cosmopolitan/default.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  checkTarget = "o//test";
+  doCheck = true;
+
   passthru.tests = lib.optionalAttrs (stdenv.buildPlatform == stdenv.hostPlatform) {
     hello = runCommand "hello-world" { } ''
       printf 'main() { printf("hello world\\n"); }\n' >hello.c
