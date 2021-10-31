From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: unstable-2021-09-01 -> 7.2.2
Date: Sun, 31 Oct 2021 21:44:36 +0000
Message-ID: <143413.rc739880310@nixpkgs.nixlore.dev>
In-Reply-To: <143413.rc738562354@nixpkgs.nixlore.dev>
References: <143413@nixpkgs.nixlore.dev> <143413.rc738562354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143413#discussion_r739880310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -118,9 +120,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    passthru.updateScript = pkgs.writeShellScript "botamusique-updater" ''
> -    export PATH=${lib.makeBinPath [ coreutils nix-prefetch-git jq nodePackages.node2nix ]}
> +    export PATH=${lib.makeBinPath [ coreutils curl gnused nix-prefetch-git jq nodePackages.node2nix ]}
> +
> +    OWNER=azlux
> +    REPO=botamusique
> +    VERSION=$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r '.tag_name')

> Is this so r-ryantm can do them?

For example or people that exhausted the unauthenticated API rate limit.

> Do you have an example?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/linkerd/update-stable.sh#L8
