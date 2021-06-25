From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Fri, 25 Jun 2021 20:58:47 +0000
Message-ID: <127736.rc659032842@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc656790268@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc656790268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659032842
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -341,22 +342,22 @@ declare -a allPlatOffsets=(-1 0 1)
>  # implements.
>  findInputs() {
>      local -r pkg="$1"
> -    local -ri hostOffset="$2"

Abandon all hopes of types, it's bash :D 

If I remember correctly, `-i` changes the parser on the fly. It also doesn't catch errors so it's not super useful. Eg: `declare -ri foo=bar && echo $foo` will output `0`
