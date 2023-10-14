From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.3.2 -> 0.3.3
Date: Sat, 14 Oct 2023 20:56:06 +0000
Message-ID: <260876.rc1359642625@nixpkgs.nixlore.dev>
In-Reply-To: <260876.rc1358956217@nixpkgs.nixlore.dev>
References: <260876@nixpkgs.nixlore.dev> <260876.rc1358956217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260876#discussion_r1359642625
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mission-center/default.nix b/pkgs/applications/misc/mission-center/default.nix
> @@ -102,14 +102,24 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> -    echo -e "[wrap-file]\ndirectory = nvtop-src\n[provide]\ndependency_names = nvtop" > ./subprojects/nvtop.wrap
> -    cp -r --no-preserve=mode,ownership "${nvtop}" ./subprojects/nvtop-src
> -    cd ./subprojects/nvtop-src
> +    SRC_GATHERER=/build/source/src/sys_info_v2/gatherer

Seems like it work. Is it what you were suggesting ?
