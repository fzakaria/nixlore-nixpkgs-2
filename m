From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv/generic: Add explicit "non-empty string" operator
Date: Fri, 26 Nov 2021 01:38:53 +0000
Message-ID: <147448.patch.e1b138da7f90@nixpkgs.nixlore.dev>
In-Reply-To: <147448@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448/commits/e1b138da7f903596b5711e8ca649ca6cc5e2a39f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index 3c2e4fcffc96..d0e6576ffa60 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -21,6 +21,6 @@ mkdir "$out"
 # in stdenv.
 mkdir "$out/nix-support"
 
-if [ "${propagatedUserEnvPkgs[*]}" ]; then
+if [ -n "${propagatedUserEnvPkgs[*]:-}" ]; then
     printf '%s ' "${propagatedUserEnvPkgs[@]}" > "$out/nix-support/propagated-user-env-packages"
 fi
