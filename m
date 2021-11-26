From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv/generic: Quote variable references
Date: Fri, 26 Nov 2021 01:38:52 +0000
Message-ID: <147448.patch.c7eabe4a06c7@nixpkgs.nixlore.dev>
In-Reply-To: <147448@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448/commits/c7eabe4a06c754b0073c3a2010c64a73e1ff6933
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per ShellCheck <https://github.com/koalaman/shellcheck/wiki/SC2154>.

Have to allow `propagatedUserEnvPkgs` to be undefined, since it's not
defined when building bootstrap-stage0-stdenv-linux.
---
 pkgs/stdenv/generic/builder.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index 4a298399e957..3c2e4fcffc96 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -6,7 +6,7 @@ for i in $initialPath; do
     PATH=$PATH${PATH:+:}$i/bin
 done
 
-mkdir $out
+mkdir "$out"
 
 {
     echo "export SHELL=$shell"
@@ -19,7 +19,8 @@ mkdir $out
 
 # Allow the user to install stdenv using nix-env and get the packages
 # in stdenv.
-mkdir $out/nix-support
+mkdir "$out/nix-support"
+
 if [ "${propagatedUserEnvPkgs[*]}" ]; then
-    printf '%s ' "${propagatedUserEnvPkgs[@]}" > $out/nix-support/propagated-user-env-packages
+    printf '%s ' "${propagatedUserEnvPkgs[@]}" > "$out/nix-support/propagated-user-env-packages"
 fi
