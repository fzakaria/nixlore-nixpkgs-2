From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen 3.2.0 -> 4.0.0
Date: Tue, 10 Aug 2021 01:46:38 +0000
Message-ID: <133306.rc685631133@nixpkgs.nixlore.dev>
In-Reply-To: <133306.patch.2f59b54e3f13@nixpkgs.nixlore.dev>
References: <133306@nixpkgs.nixlore.dev> <133306.patch.2f59b54e3f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133306#discussion_r685631133
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -1,39 +1,51 @@
> [...]
>        PATH =
>          lib.makeBinPath
> -        [imagemagick i3lock-color xdpyinfo xrandr bc feh procps xrdb];
> +        [ bc coreutils i3lock-color gawk gnugrep gnused imagemagick procps xdpyinfo xrandr xset ];
>      in ''
>        mkdir -p $out/bin
>        cp betterlockscreen $out/bin/betterlockscreen
>        wrapProgram "$out/bin/betterlockscreen" --prefix PATH : "$out/bin:${PATH}"

```suggestion
      wrapProgram "$out/bin/betterlockscreen" --prefix PATH : "$out/bin:${PATH}"
      runHook postInstall
```
