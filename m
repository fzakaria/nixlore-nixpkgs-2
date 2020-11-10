From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Tue, 10 Nov 2020 22:45:15 +0000
Message-ID: <103102.c725012817@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-725012817
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I noticed that runtime closures were dramatically increased with this option:

- **wine32** (minimal): 829.3M -> 2.6G
- **wine64** (minimal): 912.5M -> 2.6G
- **wineWow** (minimal): 1.5G -> 4.9G

It looks like development header files from `mingw-64-gcc` are being referenced in all DLLS under `lib/wine`. For example, these paths are referenced in the wine32 build:
```
/nix/store/4pif79nqpcigcrq3934p0jaijq24dy3v-i686-w64-mingw32-stage-final-gcc-debug-9.3.0/i686-w64-mingw32/sys-include
/nix/store/lwlaj95fph6gbvvcnnzg1pws9vqa1np7-mingw-w64-6.0.0-i686-w64-mingw32-dev/include
/nix/store/xrswl3dhfjb3zi4dri7ijwzp2ql4zjkv-mingw-w64-6.0.0-i686-w64-mingw32-headers/include
/nix/store/xrswl3dhfjb3zi4dri7ijwzp2ql4zjkv-mingw-w64-6.0.0-i686-w64-mingw32-headers/include/psdk_inc
```

Right now I'm looking into why they're being added and if they can be removed / reduced.
