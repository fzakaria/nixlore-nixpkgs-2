From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Sat, 09 Jan 2021 14:27:55 +0000
Message-ID: <106857.rc554433206@nixpkgs.nixlore.dev>
In-Reply-To: <106857.rc551013681@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.rc551013681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r554433206
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -244,7 +267,16 @@ let
> [...]
> +
> +      } // (optionalAttrs (data.webroot != null) {
> +        # Lego always tries to create .well-known/acme-challenge, but if webroot is owned
> +        # by the wrong user then it will crash and break cert renewal.
> +        ExecStartPre = "+" + pkgs.writeShellScript "acme-${cert}-make-webroot" ''
> +          mkdir -p '${data.webroot}/.well-known/acme-challenge'
> +          cd '${data.webroot}'
> +          chown 'acme:${data.group}' . .well-known .well-known/acme-challenge

Yeah, that's a good idea. I'll give it a shot and see what happens
