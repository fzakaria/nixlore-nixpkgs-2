From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add maxConcurrentRenewals option
Date: Mon, 07 Aug 2023 21:34:34 +0000
Message-ID: <246665.rc1286403021@nixpkgs.nixlore.dev>
In-Reply-To: <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
References: <246665@nixpkgs.nixlore.dev> <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246665#discussion_r1286403021
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -266,6 +266,36 @@ in {
> [...]
> +              "g.example.test" = vhostBase // {
> +                enableACME = true;
> +              };
> +            };
> +
> +            systemd.services = {
> +              "acme-a.example.test".serviceConfig.ExecStartPre = "+" + (pkgs.writeShellScript "test-a" ''
> +                test "$(systemctl is-active acme-{f,g}.example.test.service | grep activating | wc -l)" -le 0

Clever approach of checking the mutual exclusion.
I wonder whether it makes sense to check with `maxConcurrentRenewals > 1` as well, as the possibility of allowing a certain amount of parallel runs is what makes this issue rather complex. But checking whether this parallelism actually happens might be too cumbersome in test VM environments, making your existing test at least a good smoke test to notice when limiting breaks at all.
