From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 14 Jul 2023 22:06:15 +0000
Message-ID: <237838.rc1264208508@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1257485110@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1257485110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1264208508
X-GitHub-Login: jsoo1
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

I think once you've done it once, you may want to be reminded to remove a stale `upgradeFrom`. What do you think?
