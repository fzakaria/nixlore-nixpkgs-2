From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammactl: init at unstable-2021-09-13
Date: Wed, 09 Mar 2022 00:18:16 +0000
Message-ID: <163388.rc822184914@nixpkgs.nixlore.dev>
In-Reply-To: <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
References: <163388@nixpkgs.nixlore.dev> <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163388#discussion_r822184914
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-gammactl/default.nix b/pkgs/tools/wayland/wl-gammactl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "master-20210913";
> +
> +  src = fetchFromGitHub {
> +    owner = "mischw";
> +    repo = pname;
> +    rev = "e2385950d97a3baf1b6e2f064dd419ccec179586";
> +    sha256 = "4ve38pMGKDDC4oZZERyPdxVJX4RgHwYqX6IUQQ2GpGg=";
> +    fetchSubmodules = true;

It seems this is only necessary because upstream has opted to vendor in `wlr-protocols`. I don't think that's needed, you can just take them from wlroots at build-time?
