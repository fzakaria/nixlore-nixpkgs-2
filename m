From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nfc: 0.1.0 -> 0.1.1
Date: Mon, 11 Jul 2022 09:13:30 +0000
Message-ID: <181039.rc917713417@nixpkgs.nixlore.dev>
In-Reply-To: <181039.patch.b5631096fa5e@nixpkgs.nixlore.dev>
References: <181039@nixpkgs.nixlore.dev> <181039.patch.b5631096fa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181039#discussion_r917713417
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -959,6 +959,16 @@ self: super: builtins.intersectAttrs super {
>      '';
>    }) super.jacinda;
>  
> +  nfc = overrideCabal (drv: {
> +    isExecutable = true;
> +    executableHaskellDepends = with pkgs.haskellPackages; [ base base16-bytestring bytestring ];
> +    configureFlags = [ "-fbuild-examples" ];

```suggestion
    configureFlags = old.configureFlags or [] ++ [ "-fbuild-examples" ];
```
