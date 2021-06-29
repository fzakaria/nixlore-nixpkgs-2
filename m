From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_5_13.perf: fix build
Date: Tue, 29 Jun 2021 22:30:35 +0000
Message-ID: <128537.rc661006297@nixpkgs.nixlore.dev>
In-Reply-To: <128537.patch.a128e443c4cf@nixpkgs.nixlore.dev>
References: <128537@nixpkgs.nixlore.dev> <128537.patch.a128e443c4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128537#discussion_r661006297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -1,7 +1,11 @@
> [...]
> +, zlib
> +, withGtk ? false
> +, gtk2 ? null
> +, withZstd ? true, zstd
> +, withLibcap ? true, libcap
>  }:
>  
>  with lib;

and remove ``assert withGtk -> gtk2 != null;``
