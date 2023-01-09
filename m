From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 00:13:02 +0000
Message-ID: <209620.rc1064225721@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186745@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064225721
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7a9ZVvobWH/gPxa3cFiPL+vlu8h1Dxtcq0trm3HzlQg=";
>    };
>  
> -  dontBuild = false;
> +  # use whitespace to show osh arithmetic is not file redirection

Might be able to do something like `nix-shell -p oil --command "osh -n AAXtoMP3"`?

Edit: If that *doesn't* trigger it, it may be a sign that this has been fixed in a more recent oil release than resholve currently uses.

Edit2: Was this the same error?
```console
$ curl https://raw.githubusercontent.com/KrumpetPirate/AAXtoMP3/master/AAXtoMP3 > AAXtoMP3
...

$ nix-shell -p oil --command "osh -n AAXtoMP3"
    for (( n=0; n<(20-(percentage/5)); n++ )) ; do progressbar="$progressbar "; done
                      ^
AAXtoMP3:204: Unexpected left paren (might need a space before it)
```
