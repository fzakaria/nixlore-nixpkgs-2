From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: add denyInterfaces option
Date: Mon, 27 Feb 2023 23:42:34 +0000
Message-ID: <173697.rc1119427863@nixpkgs.nixlore.dev>
In-Reply-To: <173697.rc1118175951@nixpkgs.nixlore.dev>
References: <173697@nixpkgs.nixlore.dev> <173697.rc1118175951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173697#discussion_r1119427863
X-GitHub-Login: jmbaur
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

Yes, I hadn't seen that function before, thanks!
