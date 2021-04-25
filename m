From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Sun, 25 Apr 2021 23:34:47 +0000
Message-ID: <120638.rc619897779@nixpkgs.nixlore.dev>
In-Reply-To: <120638.rc619894010@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.rc619894010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r619897779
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

Can you ask the upstream about setting up entrypoints/scripts?

https://python-packaging.readthedocs.io/en/latest/command-line-scripts.html
