From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 00:52:49 +0000
Message-ID: <209620.rc1064231321@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186745@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064231321
X-GitHub-Login: urandom2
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

yep, using 0.8.12 (the version resholve packages with) gives the error we want; I will report this upstream now:
```console
[user@localhost:~/src/aaxtomp3]$ osh -n AAXtoMP3
    for (( n=0; n<(20-(percentage/5)); n++ )) ; do progressbar="$progressbar "; done
                       ^~~~~~~~~~~~
AAXtoMP3:204: Expected ) in function definition
```
EDIT: I have called out the upstream issue in the comment, thus will resolve this thread
