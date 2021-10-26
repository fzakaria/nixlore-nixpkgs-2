From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 18:32:35 +0000
Message-ID: <142850.rc736816171@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc736799308@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc736799308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736816171
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/completions-hook.sh b/pkgs/development/tools/build-managers/scala-cli/completions-hook.sh
> @@ -0,0 +1,15 @@
> [...]
> +function install_completions(){
> +  # hack to ensure the completion function looks right
> +  # as $0 is used to generate the compdef directive
> +  PATH="$out/bin:$PATH"
> +
> +  for shell in zsh bash; do
> +    scala-cli completions "$shell" > "completions_$shell"
> +    installShellCompletion --name _scala-cli "--$shell" "completions_$shell"

It doesn't work.

```diff
diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
index 800e245654e..0f6a5915af3 100644
--- a/pkgs/development/tools/build-managers/scala-cli/default.nix
+++ b/pkgs/development/tools/build-managers/scala-cli/default.nix
@@ -16,15 +16,7 @@ in
 stdenv.mkDerivation {
   pname = "scala-cli";
   inherit version;
-  buildInputs = let
-    # Implemented as a custom setup hook because autopatchelf needs to run first.
-    completionsHook = makeSetupHook { name = "completions-hook"; deps = [ installShellFiles ]; } ./completions-hook.sh;
-  in
-    [
-      coreutils
-      autoPatchelfHook
-      completionsHook
-    ];
+  buildInputs = [ coreutils autoPatchelfHook  ];
   src =
     let
       asset = assets."${system}" or (throw "Unsupported platform ${system}");
@@ -47,6 +39,19 @@ stdenv.mkDerivation {
     install -Dm755 scala-cli $out/bin/scala-cli
   '';
 
+  postInstall = ''
+    # hack to ensure the completion function looks right
+    # as $0 is used to generate the compdef directive
+    PATH="$out/bin:$PATH"
+
+    for shell in zsh bash; do
+      scala-cli completions "$shell" > "completions_$shell"
+      installShellCompletion --name _scala-cli "--$shell" "completions_$shell"
+      echo "installed completions for $shell"
+    done
+  }
+  '';
+
   meta = with lib; {
     homepage = "https://scala-cli.virtuslab.com";
     downloadPage = "https://github.com/VirtusLab/scala-cli/releases/v${version}";

```

```
tree result                                                                                                                                                             ✔ | 3s | 20:31:47 
result
└── bin
    └── scala-cli

1 directory, 1 file
```
