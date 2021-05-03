From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Mon, 03 May 2021 13:54:02 +0000
Message-ID: <121172.rc625101752@nixpkgs.nixlore.dev>
In-Reply-To: <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev> <121172.patch.757a455ddeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#discussion_r625101752
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -8,32 +8,40 @@ let
> [...]
>      };
> -    extraConfig = mkOption {
> -      type = types.str;
> -      description = "Extra zone config to be appended at the end of the zone section.";
> -      default = "";
> +
> +    config = {
> +      name = mkDefault name;

I think let's use the `default` attribute of the option definition instead. Then this default is visible in the rendered manual like this:
![2021-05-03_15-53](https://user-images.githubusercontent.com/20525370/116885080-c395ab80-ac27-11eb-93d0-e671375f9010.png)
