From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: unstable-2021-09-01 -> 7.2.2
Date: Sat, 30 Oct 2021 13:57:10 +0000
Message-ID: <143413.rc739657208@nixpkgs.nixlore.dev>
In-Reply-To: <143413.rc738563197@nixpkgs.nixlore.dev>
References: <143413@nixpkgs.nixlore.dev> <143413.rc738563197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143413#discussion_r739657208
X-GitHub-Login: piegamesde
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

Yeah, it could be done via only one variable. But would it actually be a net improvement? This feels like change for the change's sake.
