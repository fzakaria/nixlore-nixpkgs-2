From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: tell libtool about library paths
Date: Fri, 05 Nov 2021 14:25:29 +0000
Message-ID: <144749.rc743706985@nixpkgs.nixlore.dev>
In-Reply-To: <144749.rc743696724@nixpkgs.nixlore.dev>
References: <144749@nixpkgs.nixlore.dev> <144749.rc743696724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144749#discussion_r743706985
X-GitHub-Login: alyssais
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

I'm not 100%, but I don't think so — remember, libtool isn't a dependency we're providing (and when we are providing it, all that it's doing is generating the script this applies to), so I don't think it makes sense to think of it in any role but host.  What do you think
?
