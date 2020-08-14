From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Fri, 14 Aug 2020 13:12:46 +0000
Message-ID: <94442.rc470614995@nixpkgs.nixlore.dev>
In-Reply-To: <94442.rc470502840@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev> <94442.rc470502840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r470614995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bw/env.nix b/pkgs/build-support/build-fhs-userenv-bw/env.nix
> @@ -0,0 +1,167 @@
> [...]
> +    export PKG_CONFIG_PATH=/usr/lib/pkgconfig
> +    export ACLOCAL_PATH=/usr/share/aclocal
> +
> +    ${profile}
> +  '';
> +
> +  # Compose /etc for the chroot environment
> +  etcPkg = stdenv.mkDerivation {

Ok. I was asking because @raboof was trying to remove it https://github.com/NixOS/nixpkgs/pull/80457 and I thought because we are now testing individual applications we might want to get rid of old stuff if it is not needed.
