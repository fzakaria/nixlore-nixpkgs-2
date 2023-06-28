From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Wed, 28 Jun 2023 16:45:31 +0000
Message-ID: <239424.c1611761675@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1611761675
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I used `git bisect` to identify #223861 as the possible breaking change, and as you noticed avidemux seems to be expecting the missing library in its lib64 directory.
> 
> I'm not sure how to fix the derivation, but setting `LD_LIBRARY_PATH` to /nix/store/4m7z30fmc4pkivr55ww84sjpqxy4gppi-avidemux-2.8.1/lib/ should work. For example: `LD_LIBRARY_PATH=$(dirname $(readlink -f $(which avidemux)))/../lib/ avidemux`

Thanks for looking into this. 💕
In my case `which avidemux` points to `/run/current-system/sw/`, and under its `lib` folder, the missing lib doesn't exists.

I tried setting the environment variable over my configuration.nix like this:
```
environment.variables = {
LD_LIBRARY_PATH = "${lib.getLib pkgs.avidemux}/lib";
};
```

Whith this result:
```
$ set | grep LD_LIBRARY_PATH
LD_LIBRARY_PATH /nix/store/jdzg2ghp71gg07yn3cvwdp66fgc5z8pd-avidemux-2.8.1/lib
```
(Also tried:  `[...]-avidemux-2.8.1/lib/`).

But still with the same result:
`/nix/store/jdzg2ghp71gg07yn3cvwdp66fgc5z8pd-avidemux-2.8.1/bin/avidemux: error while loading shared libraries: libADM_coreVideoCodec6.so: cannot open shared object file: No such file or directory`

Thanks again, it sounded promising. 🚀
