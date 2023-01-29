From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colima: use lima-bin on darwin for native macOS virtualization support
Date: Sun, 29 Jan 2023 16:17:31 +0000
Message-ID: <212980.rc1090001203@nixpkgs.nixlore.dev>
In-Reply-To: <212980.rc1089525010@nixpkgs.nixlore.dev>
References: <212980@nixpkgs.nixlore.dev> <212980.rc1089525010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212980#discussion_r1090001203
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +, lima-bin
>  , makeWrapper
>  , qemu
>  , testers
>  , colima
>  }:
>  
> +let lima-drv = if stdenv.isDarwin then lima-bin else lima;

@SuperSandro2000 Good idea. I added a comment and a link to the pull request for more infos.
