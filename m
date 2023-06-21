From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 18:43:36 +0000
Message-ID: <238997.rc1237436040@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237436040
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -45,6 +45,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
>            regular2 = foreground;
>          };
>        };
> +
> +      etc."gpg-agent.conf".text = ''
> +        pinentry-timeout 86400

It'd be great if we could document this change (either here via a comment or via the commit message) - otherwise it might not be clear / obvious enough in the future.

I also checked the man page but the timeout seems to come from pinentry-gnome3:
> --pinentry-timeout n
>   This option asks the Pinentry to timeout after n seconds with no user input.  The default value of 0 does not ask the pinentry to timeout, however a Pinentry may use its  own  default  timeout
>   value in this case.  A Pinentry may or may not honor this request.
