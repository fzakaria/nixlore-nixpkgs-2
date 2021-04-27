From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dask*: various improvements
Date: Tue, 27 Apr 2021 16:23:41 +0000
Message-ID: <120318.rc621383335@nixpkgs.nixlore.dev>
In-Reply-To: <120318.patch.acffa671a949@nixpkgs.nixlore.dev>
References: <120318@nixpkgs.nixlore.dev> <120318.patch.acffa671a949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120318#discussion_r621383335
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -77,14 +77,6 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  disabledTests = [
> -    "test_annotation_pack_unpack"
> -    "test_annotations_blockwise_unpack"
> -    # this test requires features of python3Packages.psutil that are
> -    # blocked in sandboxed-builds
> -    "test_auto_blocksize_csv"

This test needs to be disabled on mac since it hits the `psutil` code giving this error:
```

    def auto_blocksize(total_memory, cpu_count):
        memory_factor = 10
>       blocksize = int(total_memory // cpu_count / memory_factor)
E       TypeError: unsupported operand type(s) for //: 'int' and 'NoneType'
```
