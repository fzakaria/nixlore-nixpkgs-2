From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 30 Jun 2021 13:25:56 +0000
Message-ID: <111616.c871403063@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-871403063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is suspicious:
```
$ nix build -f. glibc
$ ldd -r ./result/lib/libc.so.6
        /nix/store/mjnbpj0xwp47gc2c80kmmkd32gbkfr0y-glibc-2.33-45/lib/ld-linux-x86-64.so.2 => /nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib64/ld-linux-x86-64.so.2 (0x00007fafd48b3000)
        linux-vdso.so.1 (0x00007ffd08ed9000)
undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE    (./result/lib/libc.so.6)
```
(the currently merged glibc shows no errors)

EDIT: it's most likely an issue with `ldd` when mixing libc versions.
