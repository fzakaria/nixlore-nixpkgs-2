From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Tue, 28 Jun 2022 14:04:01 +0000
Message-ID: <177012.rc908524739@nixpkgs.nixlore.dev>
In-Reply-To: <177012.patch.acd969a4ddfd@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.patch.acd969a4ddfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r908524739
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -280,7 +292,14 @@ in
> [...]
> +      default = throw ''The option ${opt.system} has not been set. Please set ${opt.hostPlatform} instead. Note that nixos-generate-config will set it in hardware-configuration.nix.'';
> +      defaultText = lib.literalMD ''
> +        Traditionally `builtins.currentSystem`, but unset when invoking NixOS through `lib.nixosSystem`.
> +      '';
>        description = ''
> +        This option does not need to be specified for NixOS configurations
> +        with a recently generated <literal>hardware-configuration.nix</literal>.
> +

![image](https://user-images.githubusercontent.com/496447/176198509-e4fda071-38e1-4400-b6a4-52694cc56b31.png)
