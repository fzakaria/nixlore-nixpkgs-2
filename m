From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: update script improved v1
Date: Thu, 28 Apr 2022 14:28:20 +0000
Message-ID: <170782.rc860961350@nixpkgs.nixlore.dev>
In-Reply-To: <170782.rc860958877@nixpkgs.nixlore.dev>
References: <170782@nixpkgs.nixlore.dev> <170782.rc860958877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170782#discussion_r860961350
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/update.sh b/pkgs/applications/networking/cluster/fluxcd/update.sh
> @@ -3,36 +3,39 @@
> [...]
> +        setKV vendorSha256 ${VENDOR_SHA256}
> +    else
> +        echo "Update failed. VENDOR_SHA256 is empty."
> +        exit 1
> +    fi
> +
> +    git add "$FLUXCD_PATH"/default.nix
> +    git commit -m "fluxcd: ${OLD_VERSION} -> ${LATEST_VERSION}"

I took it from another script here in nixpkgs:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/plex-media-player/update.sh#L68
It worked for them?
