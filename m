From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 30 Apr 2022 04:28:47 +0000
Message-ID: <169447.rc862296097@nixpkgs.nixlore.dev>
In-Reply-To: <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r862296097
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    mkdir -p $out/bin/res/bin/brotli
> +    ln -s ${brotli}/bin/brotli $out/bin/res/bin/brotli/
> +    mkdir -p $out/bin/res/bin/upx
> +    ln -s ${upx}/bin/upx $out/bin/res/bin/upx/
> +    mkdir -p $out/bin/res/bin/zpaq
> +    ln -s ${zpaq}/bin/zpaq $out/bin/res/bin/zpaq/
> +    mkdir -p $out/bin/res/bin/zstd
> +    ln -s ${zstd}/bin/zstd $out/bin/res/bin/zstd/

```suggestion
    install -Dm755 peazip $out/lib/peazip/peazip
    install -Dm755 pea $out/lib/peazip/pea
    mkdir -p $out/bin
    ln -s $out/lib/peazip/peazip $out/bin/peazip
    ln -s $out/lib/peazip/pea $out/bin/pea

    ## Symlink the available compression algorithm programs.
    mkdir -p $out/lib/peazip/res/bin/7z
    ln -s ${_7zz}/bin/7zz $out/lib/peazip/res/bin/7z/7z
    mkdir -p $out/lib/peazip/res/bin/brotli
    ln -s ${brotli}/bin/brotli $out/lib/peazip/res/bin/brotli/
    mkdir -p $out/lib/peazip/res/bin/upx
    ln -s ${upx}/bin/upx $out/lib/peazip/res/bin/upx/
    mkdir -p $out/lib/peazip/res/bin/zpaq
    ln -s ${zpaq}/bin/zpaq $out/lib/peazip/res/bin/zpaq/
    mkdir -p $out/lib/peazip/res/bin/zstd
    ln -s ${zstd}/bin/zstd $out/lib/peazip/res/bin/zstd/
```
