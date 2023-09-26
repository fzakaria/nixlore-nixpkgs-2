From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Tue, 26 Sep 2023 12:28:03 +0000
Message-ID: <257229.rc1337130068@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336457736@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336457736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1337130068
X-GitHub-Login: imincik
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

@maralorn , thank you for contributing to this discussion.

I personally, don't like this idea because it would complicate implementation little bit and can make navigation in the output little bit harder for the log reader. I see only little advantage of this which is reduction of few lines in the build output which is usually containing few hundreds or thousands of lines.
