From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 18:47:44 +0000
Message-ID: <238997.rc1237441076@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237441076
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -71,16 +75,53 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
>  
> -  enableOCR = true;
> -
>    testScript = { nodes, ... }: ''
>      import shlex
> +    import json
> +
> +    q = shlex.quote

Hm, not sure about this but I can live with it.
`from shlex import quote` (or `from shlex import quote as q`) would probably be nicer.
