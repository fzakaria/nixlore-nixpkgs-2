From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Sun, 24 Oct 2021 16:21:37 +0000
Message-ID: <121888.rc735140565@nixpkgs.nixlore.dev>
In-Reply-To: <121888.rc735055716@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev> <121888.rc735055716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#discussion_r735140565
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -5,215 +5,543 @@ with lib;
> [...]
> +  makeACLFile = idx: users: supplement:
> +    pkgs.writeText "mosquitto-acl-${toString idx}.conf"
> +      (concatStringsSep
> +        "\n"
> +        (flatten [
> +          supplement
> +          (mapAttrsToList
> +            (n: u: [ "user ${n}" ] ++ map (t: "topic ${t}") u.acl)

the docs say that patterns apply to all users regardless of where they're put, so we didn't add special support for them. from what gathered user headings only apply to topics, while everything before the first user section applies to anonymous logins and patterns can be put anywhere, so patterns can also be put into `listeners.*.acl` without loss of functionality.

did we go down a garden path there?
