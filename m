From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colima: use lima-bin on darwin for native macOS virtualization support
Date: Fri, 17 Feb 2023 10:21:36 +0000
Message-ID: <212980.rc1109580049@nixpkgs.nixlore.dev>
In-Reply-To: <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
References: <212980@nixpkgs.nixlore.dev> <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212980#discussion_r1109580049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,12 +1,17 @@
> [...]
> +, lima-bin
>  , makeWrapper
>  , qemu
>  , testers
>  , colima
> +  # use lima-bin on darwin to support native macOS virtualization
> +  # https://github.com/NixOS/nixpkgs/pull/209171
> +, lima-drv ? if stdenv.isDarwin then lima-bin else lima

nit I would probably inline this unless it is desirable to be overwritable
