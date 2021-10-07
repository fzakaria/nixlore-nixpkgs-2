From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-with-fonts: fix lilypond not finding its libraries
Date: Thu, 07 Oct 2021 06:54:16 +0000
Message-ID: <140490.rc723895214@nixpkgs.nixlore.dev>
In-Reply-To: <140490.patch.d28ef97a10a4@nixpkgs.nixlore.dev>
References: <140490@nixpkgs.nixlore.dev> <140490.patch.d28ef97a10a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140490#discussion_r723895214
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
> @@ -8,11 +8,11 @@ lib.appendToName "with-fonts" (symlinkJoin {
> [...]
>    postBuild = ''
> -    for p in $out/bin/*; do
> -        wrapProgram "$p" --set LILYPOND_DATADIR "$datadir"
> -    done
> -  '';
> +      install -m755 -Dt $out/bin ${lilypond}/bin/*
> +      for p in $out/bin/*; do
> +        substituteInPlace $p --replace "exec -a \"${lilypond}" "exec -a \"$out"

I have a slight preference for setting `LILYPOND_DATADIR` instead.

```suggestion
        wrapProgram "$p" --set LILYPOND_DATADIR "$out/share/lilypond/${lilypond.version}"
```
