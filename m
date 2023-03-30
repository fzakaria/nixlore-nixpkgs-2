From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for GameMode
Date: Thu, 30 Mar 2023 14:41:04 +0000
Message-ID: <223908.rc1153369943@nixpkgs.nixlore.dev>
In-Reply-To: <223908.patch.86361b5767e6@nixpkgs.nixlore.dev>
References: <223908@nixpkgs.nixlore.dev> <223908.patch.86361b5767e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223908#discussion_r1153369943
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
>      quazip
>      ghc_filesystem
>      tomlplusplus
> +    gamemode.dev
>    ] ++ lib.optional (lib.versionAtLeast qtbase.version "6") qtwayland;

```suggestion
  ] ++ lib.optional (lib.versionAtLeast qtbase.version "6") qtwayland ++ lib.optional enableGamemode gamemode.dev;
```
