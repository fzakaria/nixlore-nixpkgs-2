From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Sun, 25 Apr 2021 23:08:20 +0000
Message-ID: <120638.rc619894010@nixpkgs.nixlore.dev>
In-Reply-To: <120638.patch.016cf922fcdd@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.patch.016cf922fcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r619894010
X-GitHub-Login: evils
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

huh, i missed these, doesn't look like the v11 pypi package had these though
