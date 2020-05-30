From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: install man and shell completion
Date: Sat, 30 May 2020 18:41:28 +0000
Message-ID: <89225.rc432877549@nixpkgs.nixlore.dev>
In-Reply-To: <89225.patch.c06682b98645@nixpkgs.nixlore.dev>
References: <89225@nixpkgs.nixlore.dev> <89225.patch.c06682b98645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89225#discussion_r432877549
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyperfine/default.nix b/pkgs/tools/misc/hyperfine/default.nix
> @@ -15,8 +15,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>    buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
>  
> +  postInstall = ''
> +    installManPage doc/hyperfine.1
> +
> +    installShellCompletion \
> +      target/release/build/hyperfine-*/out/hyperfine.{bash,fish} \
> +      --zsh target/release/build/hyperfine-*/out/_hyperfine

```suggestion
      $releaseDir/build/hyperfine-*/out/hyperfine.{bash,fish} \
      --zsh $releaseDir/build/hyperfine-*/out/_hyperfine
```
