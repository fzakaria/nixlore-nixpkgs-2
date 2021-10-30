From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: unstable-2021-09-01 -> 7.2.2
Date: Sat, 30 Oct 2021 14:44:13 +0000
Message-ID: <143413.rc739661502@nixpkgs.nixlore.dev>
In-Reply-To: <143413.rc738563197@nixpkgs.nixlore.dev>
References: <143413@nixpkgs.nixlore.dev> <143413.rc738563197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143413#discussion_r739661502
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -118,9 +120,13 @@ stdenv.mkDerivation rec {
>    '';
>  
>    passthru.updateScript = pkgs.writeShellScript "botamusique-updater" ''
> -    export PATH=${lib.makeBinPath [ coreutils nix-prefetch-git jq nodePackages.node2nix ]}
> +    export PATH=${lib.makeBinPath [ coreutils curl gnused nix-prefetch-git jq nodePackages.node2nix ]}
> +
> +    OWNER=azlux
> +    REPO=botamusique

Owner and repository have a clearer meaning than path, so I think we should keep it like it is now.
