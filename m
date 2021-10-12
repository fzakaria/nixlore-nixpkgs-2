From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ms-python.python: fix #139813 and #137314 (lttng-ust and libstdc++ errors)
Date: Tue, 12 Oct 2021 21:08:48 +0000
Message-ID: <140564.rc727506010@nixpkgs.nixlore.dev>
In-Reply-To: <140564.rc727421873@nixpkgs.nixlore.dev>
References: <140564@nixpkgs.nixlore.dev> <140564.rc727421873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140564#discussion_r727506010
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17904,6 +17914,13 @@ with pkgs;
>    libunique3 = callPackage ../development/libraries/libunique/3.x.nix { };
>  
>    liburcu = callPackage ../development/libraries/liburcu { };
> +  liburcu-0-12 = liburcu.overrideAttrs (oldAttrs: rec {
> +    version = "0.12.2";
> +    src = fetchurl {
> +      url = "https://lttng.org/files/urcu/userspace-rcu-${version}.tar.bz2";
> +      sha256 = "sha256:0yx69kbx9zd6ayjzvwvglilhdnirq4f1x1sdv33jy8bc9wgc3vsf";

Done in c56da8988f3ad09f2185ed13d5d7f7f902c510e8.
