From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes: fix dependencies
Date: Fri, 21 Aug 2020 19:32:53 +0000
Message-ID: <95904.rc474895915@nixpkgs.nixlore.dev>
In-Reply-To: <95904.patch.dcd60c475c92@nixpkgs.nixlore.dev>
References: <95904@nixpkgs.nixlore.dev> <95904.patch.dcd60c475c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95904#discussion_r474895915
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/pipes/default.nix b/pkgs/misc/screensavers/pipes/default.nix
> @@ -9,11 +9,15 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
>      mkdir $out -p
>      make PREFIX=$out/ install
> +
> +    wrapProgram $out/bin/pipes.sh --set PATH "${
> +      stdenv.lib.makeBinPath [ coreutils ncurses ]
> +    }"

i find this a little more readable, especially if there were other arguments
```suggestion
    wrapProgram $out/bin/pipes.sh \
      --set PATH "${stdenv.lib.makeBinPath [ coreutils ncurses ]}"
```
