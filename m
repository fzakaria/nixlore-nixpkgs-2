From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv is broken on staging
Date: Fri, 14 Jan 2022 16:04:43 +0000
Message-ID: <154810.c1013253066@nixpkgs.nixlore.dev>
In-Reply-To: <154810@nixpkgs.nixlore.dev>
References: <154810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154810#issuecomment-1013253066
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a completely different error on `aarch64-darwin` when building `curl` on [29526bc](https://github.com/NixOS/nixpkgs/commit/29526bc2eb9463515d0568c05e28b8a3bec09c91):
> 
> ```
> building '/nix/store/c5d6fgwfm7vq8qyggxgyf09j3nqxl1a7-python3-minimal-3.9.9.drv'...
> unpacking sources
> unpacking source archive /nix/store/ka6ph2kwfm5g75zxxvvg8y08zryyh9b7-Python-3.9.9.tar.xz
> source root is Python-3.9.9
> setting SOURCE_DATE_EPOCH to timestamp 1636999517 of file Python-3.9.9/Misc/NEWS
> patching sources
> applying patch /nix/store/p4qar37zn2892m83b2lkp8fw5dsjkzxy-no-ldconfig.patch
> patching file Lib/ctypes/util.py
> applying patch /nix/store/r112dk8w7zvdjipki58ch00m825li7fq-virtualenv-permissions.patch
> patching file Lib/venv/__init__.py
> Hunk #1 succeeded at 402 with fuzz 2 (offset 23 lines).
> applying patch /nix/store/dkb2rjyj7lwmvsn4zzwx85kx8r61nk9w-darwin-libutil.patch
> patching file Modules/posixmodule.c
> Hunk #1 succeeded at 7148 (offset 1268 lines).
> applying patch /nix/store/x6aiw4vay2b63slqz5byimn0alhg5b1s-darwin-tcl-tk.patch
> patching file setup.py
> Hunk #1 succeeded at 1988 (offset 7 lines).
> applying patch /nix/store/xid1jwdpp3zvg7a9zl41snb9hgvam1w3-bpo-44689-ctypes.util.find_library-now-finds-macOS-1.patch
> patching file Misc/NEWS.d/next/macOS/2021-07-20-22-27-01.bpo-44689.mmT_xH.rst
> patching file Modules/_ctypes/callproc.c
> Reversed (or previously applied) patch detected!  Assume -R? [n]
> Apply anyway? [n]
> Skipping patch.
> 2 out of 2 hunks ignored -- saving rejects to file Modules/_ctypes/callproc.c.rej
> builder for '/nix/store/c5d6fgwfm7vq8qyggxgyf09j3nqxl1a7-python3-minimal-3.9.9.drv' failed with exit code 1
> ```

That one should have been fixed in 925bbece2f8dbfb93e2d53eef7aff30ad29df1cb
