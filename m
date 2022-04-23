From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 23 Apr 2022 02:02:17 +0000
Message-ID: <169447.c1107201197@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1107201197
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapQtAppsHook only wraps the binaries in $out/bin. The $out/lib/peazip/peazip is not wrapped. Why you what to execute it directly? This works well for me.

```
    # Binaries
    install -Dm755 peazip $out/bin/peazip
    install -Dm755 pea $out/bin/pea

    ## Symlink the available compression algorithm programs.
    mkdir -p $out/bin/res/bin/7z
    ln -s ${_7zz}/bin/7zz $out/bin/res/bin/7z/7z
    mkdir -p $out/bin/res/bin/arc
    ln -s ${archiver}/bin/arc $out/bin/res/bin/arc/
    mkdir -p $out/bin/res/bin/brotli
    ln -s ${brotli}/bin/brotli $out/bin/res/bin/brotli/
    mkdir -p $out/bin/res/bin/upx
    ln -s ${upx}/bin/upx $out/bin/res/bin/upx/
    mkdir -p $out/bin/res/bin/zpaq
    ln -s ${zpaq}/bin/zpaq $out/bin/res/bin/zpaq/
    mkdir -p $out/bin/res/bin/zstd
    ln -s ${zstd}/bin/zstd $out/bin/res/bin/zstd/
```
