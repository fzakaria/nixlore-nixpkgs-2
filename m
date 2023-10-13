From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.3.2 -> 0.3.3
Date: Fri, 13 Oct 2023 23:28:34 +0000
Message-ID: <260876.rc1358956217@nixpkgs.nixlore.dev>
In-Reply-To: <260876.patch.2f0fa5cee211@nixpkgs.nixlore.dev>
References: <260876@nixpkgs.nixlore.dev> <260876.patch.2f0fa5cee211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260876#discussion_r1358956217
X-GitHub-Login: wegank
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

Does `$NIX_BUILD_TOP` work here?
