From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: fix dead link
Date: Fri, 22 Jan 2021 09:39:24 +0000
Message-ID: <110425.rc562505912@nixpkgs.nixlore.dev>
In-Reply-To: <110425.patch.a8ebaf0623da@nixpkgs.nixlore.dev>
References: <110425@nixpkgs.nixlore.dev> <110425.patch.a8ebaf0623da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110425#discussion_r562505912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -38,9 +38,9 @@ let
>      pname = "xrdp";
>  
>      src = fetchFromGitHub {
> -      owner = "volth";
> +      owner = "neutrinolabs";
>        repo = "xrdp";
> -      rev = "refs/tags/runtime-cfg-path-${version}";  # Fixes https://github.com/neutrinolabs/xrdp/issues/609; not a patch on top of the official repo because "xorgxrdp.configureFlags" above includes "xrdp.src" which must be patched already
> +      rev = "c2f9c44d08264e5374a0db5390dd36b9290885bd";  # Fixes https://github.com/neutrinolabs/xrdp/issues/609; not a patch on top of the official repo because "xorgxrdp.configureFlags" above includes "xrdp.src" which must be patched already

This is an really old version and upstream did several releases since then including a CVE one 0.9.13.1 ``CVE-2022-4044: Local users can perform a buffer overflow attack against the xrdp-sesman service and then impersonate it``. We should probably redo the patches on a newer version. Eventually they might also be garbage collected.
