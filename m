From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Tue, 04 Aug 2020 18:03:07 +0000
Message-ID: <93370.c668743397@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-668743397
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank @jtojnar , I have now put everything together in one [branch](https://github.com/oyren/nixpkgs/tree/add-gtg), but again I am not getting anywhere.
```bash
  File "/build/source/GTG/core/dirs.py", line 23, in <module>
    from xdg.BaseDirectory import xdg_data_home, xdg_config_home, xdg_cache_home
ModuleNotFoundError: No module named 'xdg.BaseDirectory'

----------------------------------------------------------------------
Ran 82 tests in 0.056s

FAILED (errors=1)
make: *** [Makefile:30: tests] Error 1
builder for '/nix/store/s7fc87js9rzj45y5gkcwnqhasqlvq2nw-gtg-0.4.drv' failed with exit code 2
error: build of '/nix/store/s7fc87js9rzj45y5gkcwnqhasqlvq2nw-gtg-0.4.drv' failed
```
Shouldn't  `xdg` or `pyxdg` provide the required module?

By the way it would probably be better if @dasj19 maintains the package, since I'm not very familiar with python.

I saw that [pyxdg has been removed](https://github.com/getting-things-gnome/gtg/commit/233ad05e55a9b25d49e1899161087fddba254913), so I tried to set the rev value to a current commit in the master and added glib to nativeBuildInputs.
```
    rev = "6623731f301c1b9c7b727e009f4a6462ad381c68";
    sha256 = "14gxgg4nl0ki3dn913041jpyfhxsj90fkd55z6mmpyklhr8mwss1";
```
But now pycodestyle brings me a error, can I determine that pycodestyle is not called or continues despite error/warning?
```bash
make: *** [Makefile:41: pep8] Error 1
builder for '/nix/store/dnlfx7kfd8b5bkg4hdhkp1af2m5hm9fp-gtg-0.4.drv' failed with exit code 2
error: build of '/nix/store/dnlfx7kfd8b5bkg4hdhkp1af2m5hm9fp-gtg-0.4.drv' failed
```
