From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nfc: 0.1.0 -> 0.1.1
Date: Sat, 23 Jul 2022 10:04:32 +0000
Message-ID: <181039.rc928105260@nixpkgs.nixlore.dev>
In-Reply-To: <181039.rc928102778@nixpkgs.nixlore.dev>
References: <181039@nixpkgs.nixlore.dev> <181039.rc928102778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181039#discussion_r928105260
X-GitHub-Login: centromere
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

https://user-images.githubusercontent.com/543423/180600652-144c574d-b43e-4fc2-b985-ebd034b7218b.png
