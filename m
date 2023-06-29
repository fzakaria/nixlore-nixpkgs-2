From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_davinci-resolve_17.4.3_=E2=86=92_18.1.4?=
Date: Thu, 29 Jun 2023 13:14:39 +0000
Message-ID: <238026.c1613164700@nixpkgs.nixlore.dev>
In-Reply-To: <238026@nixpkgs.nixlore.dev>
References: <238026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238026#issuecomment-1613164700
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to get new DOWNLOADID for Linux. from HTTP response. it seems they also change referid https://aur.archlinux.org/cgit/aur.git/commit/PKGBUILD?h=davinci-resolve

but i have not find where it is given yet

@davidak for davinci-resolve `REFERID`, where/how did you find/got it 

https://github.com/NixOS/nixpkgs/blob/f038daef94675e1943c9fb5576d549deac05cdcd/pkgs/applications/video/davinci-resolve/default.nix#L53

I was able to get DOWNLOADID from the HTTP request response on https://www.blackmagicdesign.com/products/davinciresolve

also is https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=davinci-resolve#n97 doing some `--appimage-extract` to get all those .desktop and icon files? https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=davinci-resolve#n160

i tried to

```
nix run 'nixpkgs#appimage-run' -- ./DaVinci_Resolve_18.1.4_Linux.run --appimage-help
Uncompress DaVinci_Resolve_18.1.4_Linux.run of type 02 @ offset 193760
[================================================================================================|] 54831/54831 100%
DaVinci_Resolve_18.1.4_Linux.run is now installed in /home/yuu/.cache/appimage-run/cab14d6a6a873f649e79e1a8b6a2a446e5762bae012fc7b3d318c9d9bee5500e
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion
ResolveInstaller: Unknown option 'appimage-help'.
λ yuu @ li-nixos in /home/yuu/Downloads/sw/davinci-resolve/_
λ yuu @ li-nixos in /home/yuu/Downloads/sw/davinci-resolve/_
nix run 'nixpkgs#appimage-run' -- ./DaVinci_Resolve_18.1.4_Linux.run --appimage-extract
DaVinci_Resolve_18.1.4_Linux.run installed in /home/yuu/.cache/appimage-run/cab14d6a6a873f649e79e1a8b6a2a446e5762bae012fc7b3d318c9d9bee5500e
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion
ResolveInstaller: Unknown option 'appimage-extract'.
```

guess we need to try doing that in the buildFHSEnv? btw, what are the `-i -y -n -C` in ?

https://github.com/NixOS/nixpkgs/blob/f038daef94675e1943c9fb5576d549deac05cdcd/pkgs/applications/video/davinci-resolve/default.nix#L115
