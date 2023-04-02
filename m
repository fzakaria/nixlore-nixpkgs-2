From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trash-cli: add shell completions
Date: Sun, 02 Apr 2023 22:03:24 +0000
Message-ID: <223887.rc1155381746@nixpkgs.nixlore.dev>
In-Reply-To: <223887.rc1153411097@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev> <223887.rc1153411097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887#discussion_r1155381746
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
> @@ -43,6 +43,16 @@ python3Packages.buildPythonApplication rec {
>  
>      runHook postInstallCheck
>    '';
> +  postInstall = ''
> +    for bin in trash{,-{empty,list,put,restore}}; do
> +      $out/bin/$bin --print-completion bash > $bin

@bjornfor I had a look and iteration is not really possible since there are other commands in the bin directory that do not support the `--print-completion` option.

@lucasew Indeed, using `installShellCompletion` would be much nicer.

@Freed-Wu Could you try switching this PR over to
``` patch
diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
index f607da9099a..9a106e13ac8 100644
--- a/pkgs/tools/misc/trash-cli/default.nix
+++ b/pkgs/tools/misc/trash-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, fetchFromGitHub, installShellFiles, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
   pname = "trash-cli";
@@ -11,7 +11,9 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-TJEi7HKIrfOdb+LLRt2DN5gWdFzUeo6isb59lFLK4bQ=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ psutil six ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  propagatedBuildInputs = with python3Packages; [ psutil six shtab ];
 
   nativeCheckInputs = with python3Packages; [
     mock
@@ -22,6 +24,14 @@ python3Packages.buildPythonApplication rec {
     sed -i '/typing/d' setup.cfg
   '';
 
+  postInstall = ''
+    for bin in trash-empty trash-list trash-restore trash-put trash; do
+      installShellCompletion --cmd "$bin" \
+        --bash <("$out/bin/$bin" --print-completion bash) \
+        --zsh  <("$out/bin/$bin" --print-completion zsh)
+    done
+  '';
+
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
```
instead? I'm not sure how it works for you without adding a `shtab` build input but I needed it.
