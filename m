From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 06:41:38 +0000
Message-ID: <127736.rc656802804@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc656790268@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc656790268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r656802804
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -341,22 +342,22 @@ declare -a allPlatOffsets=(-1 0 1)
>  # implements.
>  findInputs() {
>      local -r pkg="$1"
> -    local -ri hostOffset="$2"

This is the more controversial change. -i does not work at the moment with osh.
Apparently, -i is basically a no-op in bash. The recommended way to do arithmetic is to use `((...))` where the -i does not make a difference.
There was a longer discussion though between the creator of osh and zimbatm
oilshell/oil#864
(I tried to link it in the commit message)

the -i does not come from shellcheck and could be made to work with osh, it would be a matter of making a PR upstream. At the moment it does not, so I just removed it.
(perhaps the commit title could have been clearer)
