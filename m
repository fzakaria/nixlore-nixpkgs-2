From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 20:40:07 +0000
Message-ID: <238997.rc1237667334@nixpkgs.nixlore.dev>
In-Reply-To: <238997.rc1237436040@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.rc1237436040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237667334
X-GitHub-Login: Synthetica9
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

Oh yeah I tried that but it didn't work with 0 (which was with the first value I tried), but I didn't retry with a large positive value... I'll investigate
