From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 02:37:44 +0000
Message-ID: <228986.rc1181154169@nixpkgs.nixlore.dev>
In-Reply-To: <228986.rc1181150709@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev> <228986.rc1181150709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#discussion_r1181154169
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -77,18 +80,22 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags = [
> -    "-DGMIC_QT_HOST=${if variant == "standalone" then "none" else variant}"
> -    "-DENABLE_SYSTEM_GMIC=ON"
> -    "-DENABLE_DYNAMIC_LINKING=ON"
> -  ];
> +  preConfigure = ''
> +    cd gmic-qt
> +  '';

That makes sense, but sucks a lot. I wish we had something that _did_ basically do a `cd` then without having to know what the fetcher does. Doing `cd` in `preConfigure` instead of `sourceRoot` will fail some builders (but I imagine `postPatch` should work pretty generally -- obviously that's semantically fraught though)

I guess that's out of scope for this PR though since this works 👍🏻
