From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 18:53:33 +0000
Message-ID: <238997.rc1237447731@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237447731
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -71,16 +75,53 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
>      import shlex
> +    import json
> +
> +    q = shlex.quote
> +    NODE_GROUPS = ["nodes", "floating_nodes"]
> +
> +
> +    def swaymsg(command: str = "", succeed=True, type="command"):

Optional: A docstring would be nice (but the function is well readable so it's not required).
For the other two functions it'd be a bit more useful.
