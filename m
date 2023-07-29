From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Sat, 29 Jul 2023 23:30:36 +0000
Message-ID: <215715.rc1278463778@nixpkgs.nixlore.dev>
In-Reply-To: <215715.patch.d5b6b6232c36@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev> <215715.patch.d5b6b6232c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#discussion_r1278463778
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -114,10 +126,14 @@ stdenv.mkDerivation rec {
> [...]
> +    # the replacement is the native conditional
> +    substituteInPlace gdk-pixbuf-loader/Makefile \
> +      --replace 'RUN_QUERY_LOADER_TEST = false' 'RUN_QUERY_LOADER_TEST = test -z "$(DESTDIR)"' \
>    '';
>  
>    # Not generated when cross compiling.
> -  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
> +  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''

After this PR, I also need to add this diff for librsvg to build with cross again:

```diff
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 9974826573a..87ddcd28403 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -147,11 +147,11 @@ stdenv.mkDerivation (finalAttrs: {
     mv $GDK_PIXBUF/loaders.cache.tmp $GDK_PIXBUF/loaders.cache
 
     mkdir -p "$out/share/bash-completion/completions/"
-    $out/bin/rsvg-convert --completion bash > "$out/share/bash-completion/completions/rsvg-convert"
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/rsvg-convert --completion bash > "$out/share/bash-completion/completions/rsvg-convert"
     mkdir -p "$out/share/zsh/site-functions/"
-    $out/bin/rsvg-convert --completion zsh > "$out/share/zsh/site-functions/_rsvg-convert"
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/rsvg-convert --completion zsh > "$out/share/zsh/site-functions/_rsvg-convert"
     mkdir -p "$out/share/fish/vendor_completions.d/"
-    $out/bin/rsvg-convert --completion fish > "$out/share/fish/vendor_completions.d/rsvg-convert.fish"
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/rsvg-convert --completion fish > "$out/share/fish/vendor_completions.d/rsvg-convert.fish"
   '';
 
   postFixup = lib.optionalString withIntrospection ''
```

Is this the correct approach for fixing that?

If so, I'll open a PR to fix librsvg cross (I'll probably use a `let rsvg-convert = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/rsvg-convert" in ...` to shorten it a little, though)
