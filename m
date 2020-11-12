From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add MinGW-w64 support
Date: Thu, 12 Nov 2020 05:19:44 +0000
Message-ID: <103358.c725844212@nixpkgs.nixlore.dev>
In-Reply-To: <103358@nixpkgs.nixlore.dev>
References: <103358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103358#issuecomment-725844212
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik @7c6f434c It looks like the fixup phase actually removes the reference to the debug headers in PE files when stripping is enabled, but it was disabled:

https://github.com/NixOS/nixpkgs/blob/c3d3ba47094dedfa111d3284e856f08830eb9c65/pkgs/misc/emulators/wine/base.nix#L94-L99

With stripping & MinGW-64 support enabled, a full `wineWow` build closure size gets reduced from the original 3.9GB down to 3.0GB. The problem is that strip resets the DOS stub, but wine stores information in the DOS stub to identify builtin & placeholder DLLs.

**lib/wine/kernelbase.dll**:
`dontStrip = true` vs `dontStrip = false`
![image](https://user-images.githubusercontent.com/382041/98898191-06e23f00-247b-11eb-8c5b-6e285578f30c.png)

We could try to workaround this, but this is a bug with `strip` and should probably be fixed upstream.
