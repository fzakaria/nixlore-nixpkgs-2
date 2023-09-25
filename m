From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 21:39:47 +0000
Message-ID: <257229.rc1336414241@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336311581@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336311581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336414241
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

Thanks,

I changed `showPhaseFooter` output to always duration of the phase. 

Now we have output like this:
```
nix-build -A hello 2>&1 | grep "finished phase"

finished phase: unpackPhase in 0 seconds
finished phase: patchPhase in 0 seconds
finished phase: updateAutotoolsGnuConfigScriptsPhase in 0 seconds
finished phase: configurePhase in 13 seconds
finished phase: configurePhase in 1 minutes 2 seconds
finished phase: buildPhase in 15 seconds
```

It looks to me that always having duration info can be be helpful for debugging. I hope it doesn't slow things down.
