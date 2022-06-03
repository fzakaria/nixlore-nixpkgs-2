From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 03 Jun 2022 02:32:06 +0000
Message-ID: <175649.c1145526747@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1145526747
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a issue with `nix develop` due to us converting the structured outputs to old outputs

https://github.com/NixOS/nix/blob/1892355766af57868f74a9efd75aa279b29a04f6/src/nix/get-env.sh#L114-L121
```ShellSession
$ $NIXGITS/nix/outputs/out/bin/nix develop --extra-experimental-features 'flakes nix-command' ".#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.xz"
error: builder for '/nix/store/8lx3d0d59vss0hczpd08y882688hirid-xz-5.2.5-env.drv' failed with exit code 1;
       last 2 log lines:
       > structuredAttrs is enabled
       > /nix/store/ml6njbj66c2r6h6wvn7id2kvx9gnrnxc-get-env.sh: line 129: /nix/store/ml6njbj66c2r6h6wvn7id2kvx9gnrnxc-get-env.sh: Permission denied
       For full logs, run 'nix log /nix/store/8lx3d0d59vss0hczpd08y882688hirid-xz-5.2.5-env.drv'.
```
if i apply this path(a simplified version of what i tried)
```diff
diff --git a/src/nix/get-env.sh b/src/nix/get-env.sh
index 42c806450..f554fd3fd 100644
--- a/src/nix/get-env.sh
+++ b/src/nix/get-env.sh
@@ -114,11 +114,7 @@ __escapeString() {
 # In case of `__structuredAttrs = true;` the list of outputs is an associative
 # array with a format like `outname => /nix/store/hash-drvname-outname`, so `__olist`
 # must contain the array's keys (hence `${!...[@]}`) in this case.
-if [ -e .attrs.sh ]; then
-    __olist="${!outputs[@]}"
-else
-    __olist=$outputs
-fi
+__olist=$outputs
 
 for __output in $__olist; do
     if [[ -z $__done ]]; then
```
then i get
```
[1/0/1 built, 0.0 MiB DL] building xz-5.2.5-env: structuredAttrs is enabled
nix: src/nix/develop.cc:299: std::string Common::makeRcScript(nix::ref<nix::Store>, const BuildEnvironment&, const Path&): Assertion `outputs != buildEnvironment.vars.end()' failed.
[1]    1523221 IOT instruction (core dumped)  $NIXGITS/nix/outputs/out/bin/nix develop --extra-experimental-features
```
