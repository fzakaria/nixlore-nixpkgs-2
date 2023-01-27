From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colima: use lima-bin on darwin for native macOS virtualization support
Date: Fri, 27 Jan 2023 22:52:33 +0000
Message-ID: <212980.rc1089525010@nixpkgs.nixlore.dev>
In-Reply-To: <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
References: <212980@nixpkgs.nixlore.dev> <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212980#discussion_r1089525010
X-GitHub-Login: SuperSandro2000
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

We should add a really short comment why we want this.
