From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 06 Dec 2022 23:35:39 +0000
Message-ID: <175649.c1340159210@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1340159210
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.cc` with `structuredAttrsByDefault` isn't getting the the substitutions replaced

because the env variable isn't being set

```
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index fb6e204b5d1..a166b06d895 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -338,9 +338,13 @@ printWords() {
 # Initialisation.
 
 # export all vars that should be in the ENV
+echo HERE
+declare -p env
+echo $env
 for envVar in "${!env[@]}"; do
     export "$envVar=${env[$envVar]}"
 done
+exit
 
 
 # Set a fallback default value for SOURCE_DATE_EPOCH, used by some build tools
```

```
bootstrap-stage0-glibc-bootstrap> structuredAttrs is enabled
bootstrap-stage0-glibc-bootstrap> HERE
bootstrap-stage0-glibc-bootstrap> /nix/store/k4canhqbzi9d6f5g1l3xvza5zz9r7c91-bootstrap-stage0-stdenv-linux/setup: line 355: declare: env: not found
```
