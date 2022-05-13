From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 13:21:04 +0000
Message-ID: <172820.c1126050312@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1126050312
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about the practical difference, but I heard that for firmware it's recommended to use
> 
> ```shell
> xz -C crc32 -9 --lzma2=dict=2MiB
> ```

- `-C crc32` embeds a crc32 checksum in the `xz` output and verifies it on unpacking.
- `--lzma2=dict=2MiB` limits the dictionary size to 2MiB, the default is 64MiB on the `-9` preset.

Overall these changes result in a very modest 911 bytes increase in size for the `linux-firmware` package.
