From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sun, 01 May 2022 15:05:27 +0000
Message-ID: <169447.rc862486817@nixpkgs.nixlore.dev>
In-Reply-To: <169447.rc862296097@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.rc862296097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r862486817
X-GitHub-Login: auroraanna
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

That's not really solving the problem, it's just moving it to `$out/lib/peazip`. The dev wrote me back on this. The in the source code under the `peazip-sources` folder there is a variable named `binpath` in `unit_pea.pas`. There is not an easy way to set that path for each compression program though.
