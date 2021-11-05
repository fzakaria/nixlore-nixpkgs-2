From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: tell libtool about library paths
Date: Fri, 05 Nov 2021 14:41:14 +0000
Message-ID: <144749.rc743720312@nixpkgs.nixlore.dev>
In-Reply-To: <144749.rc743696724@nixpkgs.nixlore.dev>
References: <144749@nixpkgs.nixlore.dev> <144749.rc743696724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144749#discussion_r743720312
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -986,7 +986,18 @@ patchPhase() {
>  
>  
>  fixLibtool() {
> -    sed -i -e 's^eval sys_lib_.*search_path=.*^^' "$1"
> +    local search_path
> +    for flag in $NIX_LDFLAGS; do

Right, the question then becomes: Are there other search paths (for `build` and `target`, maybe) we should take care of as well?
