From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.9 is missing Qt5 wrapper
Date: Tue, 11 May 2021 07:29:06 +0000
Message-ID: <122486.c837987223@nixpkgs.nixlore.dev>
In-Reply-To: <122486@nixpkgs.nixlore.dev>
References: <122486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122486#issuecomment-837987223
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried to change [https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/gnuradio/wrapper.nix#L99](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/gnuradio/wrapper.nix?rgh-link-date=2021-05-10T21%3A04%3A53Z#L99) with
> 
> ```diff
>      ++ lib.optionals (unwrapped.hasFeature "gr-qtgui" unwrapped.features)
>        # 3.7 builds with qt4
> -      (if unwrapped.versionAttr.major == "3.8" then
> +      (if lib.versionAtLeast unwrapped.versionAttr.major "3.8" then
>          [
> ```
> 
> Now everything is working fine !

That's great! thanks for trying. Could you please make a PR?
