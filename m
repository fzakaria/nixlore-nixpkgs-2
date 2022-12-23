From: "ArtixBTW" <ArtixBTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Fri, 23 Dec 2022 19:07:47 +0000
Message-ID: <204031.c1364241283@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1364241283
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, audio (and possibly screen sharing on Wayland) on pipewire doesn't work without `--prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/webcord` in `makeWrapper`.

On another note, it might be nicer to have a `binPath` variable in the same sense as `libPath` in case more binaries ever need to be added to `$PATH`. Something like:
```nix
binPath = lib.makeBinPath [
  xdg-utils # Opening Links
];
```
And in `makeWrapper`:
```nix
--prefix PATH : "${binPath}"
```
