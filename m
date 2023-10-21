From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Sat, 21 Oct 2023 23:17:22 +0000
Message-ID: <257229.rc1367810234@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336457736@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336457736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1367810234
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1508,31 +1508,20 @@ distPhase() {
> [...]
> -    (( delta < 30 )) && return
> 
> +    local delta=$(( endTime - startTime ))
>      local H=$((delta/3600))
>      local M=$((delta%3600/60))
>      local S=$((delta%60))
> -    echo -n "$phase completed in "
> +    echo -n "finished phase: $phase in "

Do we have consensus on this @Artturin @lorenzleutgeb @maralorn ?
Given that we have kinda 886G of build logs, I would be in favor of anything that contributes towards slowing down the rate of creating more bytes to the build logs.
