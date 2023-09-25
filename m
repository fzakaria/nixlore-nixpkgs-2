From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 19:47:14 +0000
Message-ID: <257229.rc1336321699@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336311581@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336311581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336321699
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1527,6 +1517,7 @@ showPhaseFooter() {
>      local startTime="$2"
>      local endTime="$3"
>      local delta=$(( endTime - startTime ))
> +    echo "finished phase: $phase"

@Artturin , thank you for review. I am not sure if I understand your suggestion. Do you want to always print `$phase completed in` message ? If that's true, then we need to remove line saying `(( delta < 30 )) && return` which prevents to print it if delta is less than 30.
