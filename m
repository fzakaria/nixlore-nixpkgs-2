From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 23 Oct 2023 09:36:58 +0000
Message-ID: <257229.rc1368391448@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336457736@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336457736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1368391448
X-GitHub-Login: lorenzleutgeb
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

It seems that there's agreement on unconditionally printing the start of every phase, but that there is no agreement on printing the end of every phase (my preference is to unconditionally print it, but I personally don't have to deal with hundreds of gibibytes of build logs...). A compromise that I'd agree with would be to leave the logic for printing the end of a phase unchanged (i.e., only print it if execution of the phase to longer than 30 s), merge this PR, and then start a separate discussion towards https://github.com/NixOS/nixpkgs/pull/257229#issuecomment-1774259165.
