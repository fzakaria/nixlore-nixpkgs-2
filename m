From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: unstable-2021-09-01 -> 7.2.2
Date: Thu, 28 Oct 2021 23:15:34 +0000
Message-ID: <143413.rc738835232@nixpkgs.nixlore.dev>
In-Reply-To: <143413.patch.941a8dbf0b48@nixpkgs.nixlore.dev>
References: <143413@nixpkgs.nixlore.dev> <143413.patch.941a8dbf0b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143413#discussion_r738835232
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -118,9 +120,13 @@ stdenv.mkDerivation rec {
> [...]
> +    export PATH=${lib.makeBinPath [ coreutils curl gnused nix-prefetch-git jq nodePackages.node2nix ]}
> +
> +    OWNER=azlux
> +    REPO=botamusique
> +    VERSION=$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r '.tag_name')
>  
> -    nix-prefetch-git https://github.com/azlux/botamusique > ${toString ./src.json}
> +    nix-prefetch-git --rev "$VERSION" --url https://github.com/$OWNER/$REPO > ${toString ./src.json}

And you can insert the `jq` command with a pipe here
