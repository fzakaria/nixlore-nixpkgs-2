From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 19:04:22 +0000
Message-ID: <238997.rc1237491504@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237491504
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -71,16 +75,53 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
>  
> -    def swaymsg(command: str, succeed=True):
> -        with machine.nested(f"sending swaymsg {command!r}" + " (allowed to fail)" * (not succeed)):
> -          (machine.succeed if succeed else machine.execute)(
> -            f"su - alice -c {shlex.quote('swaymsg -- ' + command)}"
> -          )
> +
> +    def walk(tree):

~~Could be moved into the `wait_for_window` function, right?~~ Nvm, it's also used for swaynag.
