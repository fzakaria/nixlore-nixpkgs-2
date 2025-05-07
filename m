From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine fails to launch anything
Date: Wed, 07 May 2025 18:27:37 +0000
Message-ID: <189567.c2859804667@nixpkgs.nixlore.dev>
In-Reply-To: <189567@nixpkgs.nixlore.dev>
References: <189567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189567#issuecomment-2859804667
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is still present, running nixpkgs unstable (25.05).

```
$ winecfg                                                                                                                                                    
wine: created the configuration directory '/home/msl/.wine'
002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
wine: Unhandled page fault on write access to 0041B5B0 at address 7BF52B47 (thread 002c), starting debugger...
002c:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 40 112" (2)
Read the Wine Developers Guide on how to set up winedbg or another debugger
wine: could not load kernel32.dll, status c0000135
004c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
wine: Unhandled page fault on write access to 0041D5EC at address 7BF52B47 (thread 004c), starting debugger...
004c:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 72 164" (2)
Read the Wine Developers Guide on how to set up winedbg or another debugger
wine: Unhandled page fault on write access to 7BA6C64C at address 7BF52B47 (thread 0044), starting debugger...
0044:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 64 100" (2)
Read the Wine Developers Guide on how to set up winedbg or another debugger
```

I think that the staging version is working. I got the above error with many of the 37 different options for installing wine offered by nixpkgs (wine, wine-wayland, wineWowPackages.stable, wineWowPackages.staging, wineWowPackages.waylandFull, winePackages.waylandFull), but was able to proceed with some others (wineWowPackages.stagingFull, winePackages.stagingFull).

I don't understand all the wine packages. Are some of them expected to not install some necessary items? Seems like the non-Full version does not work. It would be nice to have some documentation somewhere about these different options, perhaps in the NixOS manual, but with pointers from the package and the wiki.
