From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:54:23 +0000
Message-ID: <237838.rc1257487302@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1257485110@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1257485110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257487302
X-GitHub-Login: tm-drtina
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

That would log on every start of postgresql, when you cleanup the old data dir though 🤔 
(also in the case there never was an older version deployed, e.g. clean deploy directly to newer version)
