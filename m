From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 11:58:40 +0000
Message-ID: <142155.rc731787495@nixpkgs.nixlore.dev>
In-Reply-To: <142155.patch.890ca19818c9@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.patch.890ca19818c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731787495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/electrs/update.sh b/pkgs/applications/blockchains/electrs/update.sh
> @@ -0,0 +1,39 @@
> [...]
> +
> +# Fetch latest release, GPG-verify the tag, update derivation
> +
> +scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
> +nixpkgs=$(realpath "$scriptDir"/../../../..)
> +
> +oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).electrs.version" | tr -d '"')
> +version=$(curl -s --show-error "https://api.github.com/repos/romanz/electrs/releases/latest" | jq -r '.tag_name' | tail -c +2)

This could easily run into rate limits especially if it is run on r-ryantm.
