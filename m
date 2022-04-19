From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: init at 0.0.2
Date: Tue, 19 Apr 2022 09:03:35 +0000
Message-ID: <167541.rc852788019@nixpkgs.nixlore.dev>
In-Reply-To: <167541.rc851672304@nixpkgs.nixlore.dev>
References: <167541@nixpkgs.nixlore.dev> <167541.rc851672304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167541#discussion_r852788019
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "Haruno19";
> +    repo = "starfetch";
> +    rev = version;
> +    sha256 = "sha256-SwPEpulj1zPjr24M/op4IWRt+hvLjCgPNgamTLD7/GA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace ./src/starfetch.cpp --replace /usr/local/starfetch $out

I'd imagine the argument is:

> /usr/share : Architecture-independent data

https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s11.html

Within `/usr/local` you could do `/usr/local/share/starfetch` but probably not `/usr/local/starfetch`

> No other directories, except those listed below, may be in /usr/local after first installing a FHS-compliant system.

see the directories section here

https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s09.html

---

So **TL;DR** `/usr/share/starfetch` or `/usr/local/share/starfetch` would be your options
And then I personally wouldn't add a `res` subdir since your res dir already is split nicely into 2 files and a dir

```
constellations/
help_message.txt
template
```
