From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-with-fonts: fix lilypond not finding its libraries
Date: Thu, 07 Oct 2021 06:52:10 +0000
Message-ID: <140490.rc723893976@nixpkgs.nixlore.dev>
In-Reply-To: <140490.patch.d28ef97a10a4@nixpkgs.nixlore.dev>
References: <140490@nixpkgs.nixlore.dev> <140490.patch.d28ef97a10a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140490#discussion_r723893976
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
> @@ -8,11 +8,11 @@ lib.appendToName "with-fonts" (symlinkJoin {
> [...]
> -  buildInputs = [ lndir ];
>  
>    postBuild = ''
> -    for p in $out/bin/*; do
> -        wrapProgram "$p" --set LILYPOND_DATADIR "$datadir"
> -    done
> -  '';
> +      install -m755 -Dt $out/bin ${lilypond}/bin/*

This is unnecessary since we're using `symlinkJoin`.

```suggestion
```
