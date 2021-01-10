From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Add overrideable package switch
Date: Sun, 10 Jan 2021 22:24:51 +0000
Message-ID: <108966.rc554631821@nixpkgs.nixlore.dev>
In-Reply-To: <108966.patch.06c0f1655569@nixpkgs.nixlore.dev>
References: <108966@nixpkgs.nixlore.dev> <108966.patch.06c0f1655569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108966#discussion_r554631821
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -109,6 +109,12 @@ in
>          description = "Host to bind to. Defaults binding on all addresses.";
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.murmur;

Set `defaultText = "pkgs.murmur"`. Otherwise it renders like this:

![2021-01-10_23-24](https://user-images.githubusercontent.com/20525370/104137136-055dc600-539b-11eb-8c36-d48cee8575cf.png)
