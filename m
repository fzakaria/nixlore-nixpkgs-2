From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fishPlugins.foreign-env is missing a dependency
Date: Sun, 07 May 2023 21:57:20 +0000
Message-ID: <230580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230580
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See the report at https://github.com/nix-community/home-manager/issues/3940 and the discussion at https://github.com/nix-community/home-manager/pull/3955: the foreign-env fish plugin is missing an explicit dependency on `coreutils` for the `env` command.

The simple fix is to add `s|'env'|${coreutils}/bin/env|` [here](https://github.com/NixOS/nixpkgs/blob/3e313808bd2e0a0669430787fb22e43b2f4bf8bf/pkgs/shells/fish/plugins/foreign-env/default.nix#L16-L21), but ideally we should look into a more robust solution like [resholve](https://github.com/abathur/resholve) (cc. @abathur in case you have opinions).

### Notify maintainers

@jgillich @cole-h @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230580
