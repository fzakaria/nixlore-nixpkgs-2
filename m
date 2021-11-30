From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 0.30.0 -> 0.32.1
Date: Tue, 30 Nov 2021 16:04:32 +0000
Message-ID: <148004.rc759429608@nixpkgs.nixlore.dev>
In-Reply-To: <148004.patch.0f2f663d2654@nixpkgs.nixlore.dev>
References: <148004@nixpkgs.nixlore.dev> <148004.patch.0f2f663d2654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148004#discussion_r759429608
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh
> @@ -1,11 +1,11 @@
> [...]
> +#! nix-shell -i bash -p nodePackages.node2nix nodejs-12_x curl jq nix nix-prefetch-git
>  
>  set -euo pipefail
>  # cd to the folder containing this script
>  cd "$(dirname "$0")"
>  
> -CURRENT_VERSION=$(nix eval --raw '(with import ../../../../. {}; matrix-appservice-irc.version)')
> +CURRENT_VERSION=$(nix eval -f ../../../../. --raw matrix-appservice-irc.version)

Can we use the stable CLI instead?
