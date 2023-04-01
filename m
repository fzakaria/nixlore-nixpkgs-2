From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sat, 01 Apr 2023 07:21:29 +0000
Message-ID: <224042.rc1155070962@nixpkgs.nixlore.dev>
In-Reply-To: <224042.rc1155065916@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev> <224042.rc1155065916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#discussion_r1155070962
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
> @@ -6,6 +6,9 @@
>  , gettext
>  , fcitx5
>  , librime
> +, rime-data
> +, symlinkJoin
> +, rimeData ? [ rime-data ]

Thank you for your suggestion! In the NixOS CN Matrix groups, there are many rime users, we also discussed this problem, many names are suggested:

- `rimeData` (causing confusion with `rime-data`)
- `rimeDataPackages` (too long)
- `rimeDataPkgs` (more acceptable than `rimeDataPackages`)
- `rimeDicts` (rime data include not only dictionaries but schemas and OpenCC configs, etc)
- `rimeSchemas` (same problem as `rimeDicts`)
- `dataPackages`, `dataPkgs` (confusion, what data?)

I think `rimeDataPkgs` should be a good choice, I have changed the name of the argument to `rimeDataPkgs`.
