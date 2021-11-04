From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchhelfHook: call addToDepCache recursive
Date: Thu, 04 Nov 2021 11:59:50 +0000
Message-ID: <144270.c960743850@nixpkgs.nixlore.dev>
In-Reply-To: <144270@nixpkgs.nixlore.dev>
References: <144270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144270#issuecomment-960743850
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > these should not be used to satisfy dependencies,
> 
> @milahu: Yep, this is the reason why I didn't make it recursive in the first place.

... but in this case, we have a list of `buildInputs`
and it does not matter if we use, for example
`ffmpeg/lib/libffmpeg.so` or
`vlc/lib/libffmpeg.so`
as long as the ABI is compatible
... because anyway, we have both packages as dependency

also, on conflict, we could give lower priority to the deep so files
so prefer `pkg1/lib/lib.so` over `pkg2/lib/some/where/deep/lib.so`

> Do you have any data on how often this happens?

[more often than you imagine](https://www.youtube.com/watch?v=SiB8GVMNJkE) ; )

[here](https://raw.githubusercontent.com/milahu/random/master/nixos/autoPatchelfHook-recursive-find-libs/8.txt) is a 700 KByte dump, [parsed](https://github.com/milahu/random/blob/master/nixos/autoPatchelfHook-recursive-find-libs/analyze-so-files.sh) from `nix-locate`
all these are "deep" so files, where the package has no *.so files in $out/lib
column 2 shows the depth in $out/lib

one way to list the exported libraries is `pkg-config`
but only few packages have the `*.pc` files
