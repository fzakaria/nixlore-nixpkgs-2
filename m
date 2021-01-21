From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onscripter-en: 20110930 -> 20171218
Date: Thu, 21 Jan 2021 00:50:53 +0000
Message-ID: <110246.rc561439362@nixpkgs.nixlore.dev>
In-Reply-To: <110246.rc561437769@nixpkgs.nixlore.dev>
References: <110246@nixpkgs.nixlore.dev> <110246.rc561437769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110246#discussion_r561439362
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/onscripter-en/default.nix b/pkgs/games/onscripter-en/default.nix
> @@ -4,12 +4,12 @@
> [...]
> -  name = "onscripter-en-20110930";
> +  name = "onscripter-en-20171218";
>  
>    src = fetchurl {
>      # The website is not available now.
> -    url = "https://www.dropbox.com/s/ag21owy9poyr2oy/onscripter-en-20110930-src.tar.bz2";
> -    sha256 = "1kzm6d894c0ihgkwhd03x3kaqqz0sb6kf0r86xrrz12y309zfam6";
> +    url = "https://www.dropbox.com/s/ag21owy9poyr2oy/onscripter-en-20171218-src.tar.bz2";

Yeah, it simply seems to be building the older version:
```
[nix-shell:~/.cache/nixpkgs-review/pr-110246]$ ./results/onscripter-en/bin/onscripter-en  --version
System info: Intel CPU, with functions: MMX SSE SSE2
ONScripter-EN version 20110930-en 'Yakisoba' (2.94)
Original written by Ogapee <ogapee@aqua.dti2.ne.jp>,
English fork maintained by "Uncle" Mion Sonozaki <UncleMion@gmail.com>

Copyright (c) 2001-2011 Ogapee, 2007-2011 Sonozaki
This is free software; see the source for copying conditions.
```
I think the bot confused the change in the `sha256` format with a new hash :thinking: ? But I still trying to understand how it detected this update.
