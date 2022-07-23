From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nfc: 0.1.0 -> 0.1.1
Date: Sat, 23 Jul 2022 09:37:04 +0000
Message-ID: <181039.rc928102778@nixpkgs.nixlore.dev>
In-Reply-To: <181039.patch.b5631096fa5e@nixpkgs.nixlore.dev>
References: <181039@nixpkgs.nixlore.dev> <181039.patch.b5631096fa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181039#discussion_r928102778
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -963,6 +963,16 @@ self: super: builtins.intersectAttrs super {
> [...]
>  
> +  nfc = overrideCabal (drv: {
> +    isExecutable = true;
> +    executableHaskellDepends = with self; drv.executableHaskellDepends or [] ++ [ base base16-bytestring bytestring ];
> +    configureFlags = drv.configureFlags or [] ++ [ "-fbuild-examples" ];
> +    postFixup = ''
> +      ${drv.postFixup or ""}
> +      mv $out/bin $doc/bin

Why are you moving binaries to `$doc`? This will most certainly break assumptions in nixpkgs.

Better to set `enableSeparateBinOutput` to `true` and drop `postFixup` here.
