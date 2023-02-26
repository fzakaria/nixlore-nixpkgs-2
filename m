From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: add denyInterfaces option
Date: Sun, 26 Feb 2023 23:45:36 +0000
Message-ID: <173697.rc1118175951@nixpkgs.nixlore.dev>
In-Reply-To: <173697.patch.ea0dc2c5eb7c@nixpkgs.nixlore.dev>
References: <173697@nixpkgs.nixlore.dev> <173697.patch.ea0dc2c5eb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173697#discussion_r1118175951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,6 +40,15 @@ let
> [...]
>  {
> +  imports = [
> +    (
> +      lib.mkChangedOptionModule
> +        [ "services" "avahi" "interfaces" ]
> +        [ "services" "avahi" "allowInterfaces" ]
> +        (config: config.services.avahi.interfaces)
> +    )

```suggestion
    (lib.mkRenamedOptionModule [ "services" "avahi" "interfaces" ] [ "services" "avahi" "allowInterfaces" ])
```
Is this the same?
