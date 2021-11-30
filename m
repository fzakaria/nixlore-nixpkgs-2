From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 0.30.0 -> 0.32.1
Date: Tue, 30 Nov 2021 18:58:52 +0000
Message-ID: <148004.rc759574670@nixpkgs.nixlore.dev>
In-Reply-To: <148004.rc759429608@nixpkgs.nixlore.dev>
References: <148004@nixpkgs.nixlore.dev> <148004.rc759429608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148004#discussion_r759574670
X-GitHub-Login: mweinelt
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

I'm not sure what the equivalent from the 2.3 CLI would be. But I agree this can be problematic for users that didn't opt in to the experimental commands. *sigh*
