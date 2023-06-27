From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Tue, 27 Jun 2023 10:54:13 +0000
Message-ID: <121356.rc1243544791@nixpkgs.nixlore.dev>
In-Reply-To: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev> <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#discussion_r1243544791
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh b/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh
> @@ -0,0 +1,17 @@
> [...]
> +  exit 1
> +fi
> +
> +SRC_REPO="https://gitlab.com/postmarketOS/mobile-config-firefox/-/raw/$1"
> +
> +curl "$SRC_REPO/src/policies.json" > policies.json
> +echo "# Run generate.sh to update this file" > policies.nix
> +nix-instantiate --eval -E "with builtins; fromJSON (readFile ./policies.json) // { version = \"$1\"; }" >> policies.nix

I'm wondering if my approach of just putting the source json into `extraPolicyFiles` isn't simpler than having this auto-updater. See https://github.com/NixOS/nixpkgs/pull/206054/files#diff-4c976d02c3e3ea73dd536e0a87554b5aea461427d451f320b1a0ca423d7c2710R18
