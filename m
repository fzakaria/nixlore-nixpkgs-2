From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 06:16:50 +0000
Message-ID: <127736.rc656790268@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r656790268
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -341,22 +342,22 @@ declare -a allPlatOffsets=(-1 0 1)
>  # implements.
>  findInputs() {
>      local -r pkg="$1"
> -    local -ri hostOffset="$2"

Does shellcheck say to not do this? It seems reasonable to set -i:

> The variable is to be treated as an integer; 
>  arithmetic evaluation is performed when the 
>  variable is assigned a value.

https://ss64.com/bash/declare.html
