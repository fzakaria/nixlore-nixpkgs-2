From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Wed, 06 Oct 2021 14:18:47 +0000
Message-ID: <140743.rc723326447@nixpkgs.nixlore.dev>
In-Reply-To: <140743.patch.88ad030bba8b@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev> <140743.patch.88ad030bba8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#discussion_r723326447
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -192,6 +192,11 @@ let
>        ++ data.extraLegoRenewFlags
>      );
>  
> +    reloadScript = pkgs.writeShellScript "acme-${cert}-reload"
> +      (concatMapStrings
> +        (service: "systemctl --no-block try-reload-or-restart ${service}\n")

maybe `escapeShellArg` here just to be safe. you should be able to reload all units in a single call, that might be slightly more efficient
