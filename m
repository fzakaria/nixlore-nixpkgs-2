From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Wed, 04 Nov 2020 15:32:53 +0000
Message-ID: <99004.rc517430646@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r517430646
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/update-bin.sh b/pkgs/data/fonts/iosevka/update-bin.sh
> @@ -1,20 +1,20 @@
> [...]
> -set -e
> +set -euo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
>  
>  release=$(curl -s https://api.github.com/repos/be5invis/Iosevka/releases/latest)
>  
> -oldVersion=$(nix-instantiate --eval -E 'with import ./. {}; lib.getVersion iosevka-bin' | tr -d '"')
> +oldVersion=$(nix-instantiate --eval -E 'with import ../../../.. {}; lib.getVersion iosevka-bin' | tr -d '"')

This seems wrong; you're supposed to run the update script from the root directory of nixpkgs.
