From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 22:53:41 +0000
Message-ID: <257229.rc1336457736@nixpkgs.nixlore.dev>
In-Reply-To: <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336457736
X-GitHub-Login: Artturin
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

Honestly do we need this always because it's very easy to tell when a phase ended with just the header

```
gnu-config> phases: unpackPhase patchPhase configurePhase buildPhase checkPhase installPhase fixupPhase installCheckPhase distPhase
gnu-config> started phase: unpackPhase
gnu-config> finished phase: unpackPhase in 0 seconds
gnu-config> started phase: patchPhase
gnu-config> finished phase: patchPhase in 0 seconds
gnu-config> started phase: installPhase
gnu-config> finished phase: installPhase in 0 seconds
gnu-config> started phase: fixupPhase
```

```
bison> phases: unpackPhase patchPhase updateAutotoolsGnuConfigScriptsPhase configurePhase buildPhase checkPhase installPhase fixupPhase installCheckPhase distPhase
bison> started phase: unpackPhase
bison> unpacking source archive /nix/store/9vm1ihdg1ysmrjdbb80g834iizzxb4yk-bison-3.8.2.tar.gz
bison> source root is bison-3.8.2
bison> setting SOURCE_DATE_EPOCH to timestamp 1632561040 of file bison-3.8.2/src/parse-gram.output
bison> finished phase: unpackPhase in 0 seconds
bison> started phase: patchPhase
bison> finished phase: patchPhase in 0 seconds
bison> started phase: updateAutotoolsGnuConfigScriptsPhase
bison> Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
bison> Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
bison> finished phase: updateAutotoolsGnuConfigScriptsPhase in 0 seconds
bison> started phase: configurePhase
```

Kinda cluttery
