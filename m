From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Wed, 06 Oct 2021 13:57:07 +0000
Message-ID: <140743.rc723303922@nixpkgs.nixlore.dev>
In-Reply-To: <140743.patch.88ad030bba8b@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev> <140743.patch.88ad030bba8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#discussion_r723303922
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -303,6 +308,7 @@ let
>            cd /var/lib/acme/${escapeShellArg cert}
>            if [ -e renewed ]; then
>              rm renewed
> +            ${reloadScript}

reloading before postRun scripts are executed would not be helpful for us since we use postRun to set ACLs on certificates shared between multiple services
