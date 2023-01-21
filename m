From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deprecate docbook options
Date: Sat, 21 Jan 2023 22:31:40 +0000
Message-ID: <210917.rc1083343241@nixpkgs.nixlore.dev>
In-Reply-To: <210917.patch.956765c00e89@nixpkgs.nixlore.dev>
References: <210917@nixpkgs.nixlore.dev> <210917.patch.956765c00e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210917#discussion_r1083343241
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -357,6 +357,14 @@ in
>      (mkIf cfg.nixos.enable {
>        system.build.manual = manual;
>  
> +      system.activationScripts.check-manual-docbook = ''
> +        if [[ $(cat ${manual.optionsUsedDocbook}) = 1 ]]; then
> +          echo -e "\e[31mwarning\e[0m: This configuration contains option documentation in docbook." \

```suggestion
          echo -e "\e[31;1mwarning\e[0m: This configuration contains option documentation in docbook." \
```

Change from red to bold red, just like `lib.warn`.
