From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 09:58:47 +0000
Message-ID: <127736.rc665226047@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc665070458@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc665070458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665226047
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -116,13 +118,14 @@ exitHandler() {
> 
>      if [ -n "${showBuildStats:-}" ]; then
>          times > "$NIX_BUILD_TOP/.times"
> -        local -a times=($(cat "$NIX_BUILD_TOP/.times"))
> +        local -a buildTimesArray
> +        IFS=" " read -r -a buildTimesArray < "$NIX_BUILD_TOP/.times"

This one was just a shell check
