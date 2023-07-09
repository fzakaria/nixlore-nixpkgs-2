From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:39:13 +0000
Message-ID: <237838.rc1257485110@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257485110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +36,32 @@ let
> [...]
> +  upgradeScript =
> +    assert lib.versionOlder cfg.upgradeFrom.package.version cfg.package.version;
> +    pkgs.writeShellApplication {
> +      name = "upgrade.sh";
> +      runtimeInputs = [];
> +      text = ''
> +        # There is no old version to upgrade from - noop
> +        [[ -d "${cfg.upgradeFrom.dataDir}" ]] || exit 0

We should at least log something. If you wrote the wrong postgres version in the settings you will wonder why nothing happens.
