From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nfc: 0.1.0 -> 0.1.1
Date: Sun, 24 Jul 2022 15:20:26 +0000
Message-ID: <181039.rc928273970@nixpkgs.nixlore.dev>
In-Reply-To: <181039.rc928102778@nixpkgs.nixlore.dev>
References: <181039@nixpkgs.nixlore.dev> <181039.rc928102778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181039#discussion_r928273970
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

Since there are no binaries end-users would install nor would end users ever install this package directly (since it's just a library being pulled in), the `bin` output is free and probably easiest to use.
