From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Include hostname in udhcpc DHCP options
Date: Sun, 07 May 2023 20:12:13 +0000
Message-ID: <229488.rc1186908007@nixpkgs.nixlore.dev>
In-Reply-To: <229488.rc1186867851@nixpkgs.nixlore.dev>
References: <229488@nixpkgs.nixlore.dev> <229488.rc1186867851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229488#discussion_r1186908007
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -39,6 +39,9 @@ let
>        fi
>      '';
>  
> +  udhcpcHostnameArg = if cfg.udhcpc.hostName != ""
> +                        then  "-x hostname:${config.networking.hostName}"
> +                        else "";

I've applied your suggestion, it's certainly cleaner.

> Also this should probably be rather a default 

What do you mean here? The value of the option has a sensible default already, no? Are you talking about some function I should be using that simplifies this?

> or apply option.

I'm not sure what you mean by this. Some searching reveals a `apply` argument, but it doesn't seem official as per https://nixos.org/manual/nixos/unstable/index.html#sec-option-declarations

Does using it mean that value of `cfg.udhcpc.hostName` will be the string `-x hostname:...` ? If so, that makes re-use hard, no?
