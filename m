From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Sun, 24 Oct 2021 03:10:04 +0000
Message-ID: <121888.rc735055716@nixpkgs.nixlore.dev>
In-Reply-To: <121888.patch.729ec9f72e74@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev> <121888.patch.729ec9f72e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#discussion_r735055716
X-GitHub-Login: mweinelt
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

This only allows topics in the acl but not patterns, which was previously possible and as such represents a regression.

https://mosquitto.org/man/mosquitto-conf-5.html#idm44
