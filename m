From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix build references when cross-compiling
Date: Thu, 23 Jun 2022 06:39:50 +0000
Message-ID: <178352.rc904634269@nixpkgs.nixlore.dev>
In-Reply-To: <178352.patch.350e8ad0e4fc@nixpkgs.nixlore.dev>
References: <178352@nixpkgs.nixlore.dev> <178352.patch.350e8ad0e4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178352#discussion_r904634269
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23224,7 +23224,7 @@ with pkgs;
>  
>      # latest 6.8 mysteriously fails to parse '@headings single':
>      #   https://lists.gnu.org/archive/html/bug-texinfo/2021-09/msg00011.html
> -    texinfo = texinfo6_7;
> +    texinfo = buildPackages.texinfo6_7;

I wonder why this is needed. `gpm` seems to put `texinfo` into `nativeBuildInputs`. I would expect it to be enough.
