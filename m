From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.mingwW64.haskellPackages.hakyll: Fix build
Date: Sat, 27 May 2023 12:40:55 +0000
Message-ID: <234403.c1565395409@nixpkgs.nixlore.dev>
In-Reply-To: <234403@nixpkgs.nixlore.dev>
References: <234403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234403#issuecomment-1565395409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I explicitly remove terminfo package, it fails with missing `windows.h`:
```
includes/Rts.h:29:10: error:
     fatal error: windows.h: No such file or directory
       29 | #include <windows.h>
          |          ^~~~~~~~~~~
   |
29 | #include <windows.h>
```
I guess I will keep using `haskell.nix` for Windows cross-compilation.
