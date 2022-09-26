From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Add shell-wrapper which detects ABI incompatibilities
Date: Mon, 26 Sep 2022 16:22:41 +0000
Message-ID: <192540.rc980261365@nixpkgs.nixlore.dev>
In-Reply-To: <192540.patch.52962fa0a8cc@nixpkgs.nixlore.dev>
References: <192540@nixpkgs.nixlore.dev> <192540.patch.52962fa0a8cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192540#discussion_r980261365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -731,12 +731,32 @@ self: super: builtins.intersectAttrs super {
> [...]
>      enableSharedExecutables = true;
> -    postInstall = "ln -s $out/bin/haskell-language-server $out/bin/haskell-language-server-${self.ghc.version}";
> +    # The shell script wrapper checks that the runtime ghc and its boot packages match the ghc hls was compiled with.
> +    # This prevents linking issues when running TH splices.
> +    postInstall = ''
> +      mv "$out/bin/haskell-language-server" "$out/bin/.haskell-language-server-${self.ghc.version}-unwrapped"
> +      BOOT_PKGS=`ghc-pkg-${self.ghc.version} --global list --simple-output`
> +      ${pkgs.gnused}/bin/sed \

```suggestion
      ${pkgs.buildPackages.gnused}/bin/sed \
```
