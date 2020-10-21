From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use the new zstd compression of kernel 5.9
Date: Wed, 21 Oct 2020 21:38:59 +0000
Message-ID: <101108.c713892575@nixpkgs.nixlore.dev>
In-Reply-To: <101108@nixpkgs.nixlore.dev>
References: <101108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101108#issuecomment-713892575
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the initrd image:

For me (which might differ from the stock kernel NixOS provides):
```
$ zgrep CONFIG_RD /proc/config.gz
# CONFIG_RD_GZIP is not set
# CONFIG_RD_BZIP2 is not set
# CONFIG_RD_LZMA is not set
# CONFIG_RD_XZ is not set
CONFIG_RD_LZO=y
# CONFIG_RD_LZ4 is not set
CONFIG_RD_ZSTD=y
```

`CONFIG_RD_ZSTD` is already enabled, so set `boot.initrd.compressor = "${lib.getBin pkgs.zstd}/bin/zstd";`
This enables ZSTD compression for initrd.

However, `# CONFIG_KERNEL_ZSTD is not set` which will need `zstd` added to `nativeBuildInputs` as mentioned above.
