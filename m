From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Mon, 26 Apr 2021 13:48:39 +0000
Message-ID: <120638.rc620314132@nixpkgs.nixlore.dev>
In-Reply-To: <120638.rc619894010@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.rc619894010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r620314132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -1,22 +1,31 @@
> [...]
> +    repo = "python-btrfs";
> +    rev = "v${version}";
> +    sha256 = "sha256-ZQSp+pbHABgBTrCwC2YsUUXAf/StP4ny7MEhBgCRqgE=";
>    };
>  
> +  postInstall = ''
> +    mkdir -p "$out/bin"
> +    mv bin/btrfs-* "$out/bin"

https://github.com/knorrie/python-btrfs/pull/30

Please fetchpatch and we drop this after the next release.
