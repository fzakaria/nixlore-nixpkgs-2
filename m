From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 18:05:53 +0000
Message-ID: <237838.rc1270949870@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270949870
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-upgrade.nix b/nixos/tests/postgresql-upgrade.nix
> @@ -0,0 +1,144 @@
> [...]
> +          )
> +
> +          end.copy_from_host(
> +              source=tmp,
> +              target="${builtins.dirOf nodes.end.services.postgresql.dataDir}",
> +          )
> +          end.succeed("systemctl start postgresql.service")
> +          end.succeed("${verify}/bin/verify")

I'd prefer to simulate a `switch-to-configuration.pl`/`nixos-rebuild` here. This can be done by using specialisations. See for instance `nixos/tests/switch-test.nix`.

That way we'd do this under even more realistic conditions :)
