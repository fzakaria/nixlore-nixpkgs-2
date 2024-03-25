From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Mon, 25 Mar 2024 10:20:27 +0000
Message-ID: <257904.c2017663967@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-2017663967
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to work around this by passing a full path to the font file.
> 
> ```diff
>    console = {
> -    font = "ter-120n";
> +    font = "${pkgs.terminus_font}/share/consolefonts/ter-120n.psf.gz";
>    };
> ```
> 
> `setfont(8)` says:
> 
> ```
> FILES
>        /nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/share/consolefonts
>               The default font directory.
> 
>        /nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/share/unimaps
>               The default directory for Unicode maps.
> 
>        /nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/share/consoletrans
>               The default directory for screen mappings.
> ```
> 
> but the implementation links the fonts to `/etc`, how did this ever work?

Should the type of that option then be changed to `package` instread of a string? If that is the preferred solution I can submit a PR. I'm running into this issue aswell and would like to solve it properly.
