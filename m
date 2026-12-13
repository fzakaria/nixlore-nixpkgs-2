From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/cygwin: record every build input as a runtime dependency
Date: Sun, 13 Dec 2026 22:18:06 +0000
Message-ID: <602079.patch.6559121c4f59@nixpkgs.nixlore.dev>
In-Reply-To: <602079@nixpkgs.nixlore.dev>
References: <602079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602079/commits/6559121c4f59b3128373561dc3da8c5d027a660c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh b/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh
index 7cb6a58f180b..338633a81dbf 100644
--- a/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh
+++ b/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh
@@ -6,11 +6,11 @@ postFixupHooks+=(_cygwinAllBuildInputsAsRuntimeDep)
 _cygwinAllBuildInputsAsRuntimeDep() {
     if [ -n "$buildInputs" ]; then
         mkdir -p "$out/nix-support"
-        echo "$buildInputs" >> "$out/nix-support/cygwin-buildinputs-as-runtime-deps"
+        echo "${buildInputs[*]}" >> "$out/nix-support/cygwin-buildinputs-as-runtime-deps"
     fi
 
     if [ -n "$nativeBuildInputs" ]; then
         mkdir -p "$out/nix-support"
-        echo "$nativeBuildInputs" >> "$out/nix-support/cygwin-buildinputs-as-runtime-deps"
+        echo "${nativeBuildInputs[*]}" >> "$out/nix-support/cygwin-buildinputs-as-runtime-deps"
     fi
 }
