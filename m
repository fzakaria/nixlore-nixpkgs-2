From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 1.0.10
Date: Fri, 29 Jul 2022 14:41:15 +0000
Message-ID: <179081.rc933343407@nixpkgs.nixlore.dev>
In-Reply-To: <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
References: <179081@nixpkgs.nixlore.dev> <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179081#discussion_r933343407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tradingview/update.sh b/pkgs/applications/office/tradingview/update.sh
> @@ -0,0 +1,47 @@
> [...]
> +# "revision" is the actual version identifier on snapcraft, the "version" is
> +# just for human consumption. Revision is just an integer that gets increased
> +# by one every (stable or unstable) release.
> +upstream_revision="${snap_info[0]}"
> +sha512="${snap_info[1]}"
> +upstream_version="${snap_info[2]}"
> +last_updated="${snap_info[3]}"
> +sri_hash=$(nix hash to-sri --type sha512 $sha512)

Why are we using sha512? Standard is sha256.

Also why are we converting it in the first place? If upstream has a sha512 that works then we should use it without base64 encoding. This makes things a lot easier to double check.
