From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 25 Jan 2022 18:20:04 +0000
Message-ID: <141883.c1021477703@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1021477703
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. im using `ccache` with  success. i even get cache hits in "direct mode" = no C preprocessor
```
./build-qt6-qtsvg.sh
run 1: real 5m40.369s
run 2: real 1m51.376s
3x faster

./build-qt6-qtserialport.sh
run 1: real 1m31.229s
run 2: real 0m29.038s
3x faster

./build-qt6-qtshadertools.nix
run 1: real 18m5.639s
run 2: real 0m55.255s
18x faster
```
also works with `sccache` which allows distributed builds,
but i guess `qtwebengine` is too small to justify the complexity

edit:

> i even get cache hits in "direct mode" = no C preprocessor

revoke. different input paths will change the cache key : /
ideally, ccache should hash only file contents, but not file paths ...
and, ccache should analyze file-dependencies (not package-dependencies)
