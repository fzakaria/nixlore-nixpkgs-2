From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine{Unstable,Staging}: 7.4 -> 7.8; winetricks: 20210825 -> 20220411
Date: Sat, 07 May 2022 07:57:57 +0000
Message-ID: <170943.c1120159968@nixpkgs.nixlore.dev>
In-Reply-To: <170943@nixpkgs.nixlore.dev>
References: <170943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170943#issuecomment-1120159968
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS config uses 12 cores by default, and from the moment I started building the PR I'm getting errors like 
```
/nix/store/8x3b9g3hjyw1fdkfry01yhp8lkccnfi7-x86_64-w64-mingw32-binutils-2.38/bin/x86_64-w64-mingw32-dlltool: dlls/iphlpapi/libiphlpapi.delay.a: error reading iphlpapi_dll_s00001.o: No such file or directory
winebuild: /nix/store/8x3b9g3hjyw1fdkfry01yhp8lkccnfi7-x86_64-w64-mingw32-binutils-2.38/bin/x86_64-w64-mingw32-dlltool failed with status 1
make: *** [Makefile:96346: dlls/iphlpapi/libiphlpapi.delay.a] Error 1
make: *** Waiting for unfinished jobs....
/nix/store/8x3b9g3hjyw1fdkfry01yhp8lkccnfi7-x86_64-w64-mingw32-binutils-2.38/bin/x86_64-w64-mingw32-dlltool: dlls/iphlpapi/libiphlpapi.cross.a: error reading iphlpapi_dll_t.o: No such file or directory
winebuild: /nix/store/8x3b9g3hjyw1fdkfry01yhp8lkccnfi7-x86_64-w64-mingw32-binutils-2.38/bin/x86_64-w64-mingw32-dlltool failed with status 1
make: *** [Makefile:96346: dlls/iphlpapi/libiphlpapi.cross.a] Error 1
```

When I build wine 7.4 off its original commit dd6c7096d629d9c6814c6980180254d3336a9a3b I see no such problem (35619ce1e513fa044b341f62a633deaa458eed06 is still okay as well). But on current master (without this PR) I do get it. It's been a huge pain trying to bisect the problem because of the long compile times.

Setting `enableParallelBuilding = false`; makes it go away, but that will make rebuilding the wine variants take way too much time.
