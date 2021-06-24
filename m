From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Thu, 24 Jun 2021 04:36:33 +0000
Message-ID: <127736.rc657618610@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc656790268@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc656790268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r657618610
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

Here is more relevant things around this at http://mywiki.wooledge.org/BashGuide/Parameters
Specifically
```
However, in practice the use of declare -i is exceedingly rare. In large part, this is because it creates behavior that can be surprising to anyone trying to maintain the script, who misses the declare statement. Most experienced shell scripters prefer to use explicit arithmetic commands (with ((...)) or let) when they want to perform arithmetic. 
```
