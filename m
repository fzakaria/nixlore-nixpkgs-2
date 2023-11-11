From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Sat, 11 Nov 2023 16:21:10 +0000
Message-ID: <206495.c1806856918@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1806856918
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's likely the glibc version. Starting with `--debug 5` will show some glibc related error messages. I've rebased and switched to the latest beta release (1.8.0), but that now fails because of changes in `tbb` and `wxGTK`. Starting point might be `prusa-slicer` which incorporates some patches to support `wxGTK32` patches.

With `glibc` updated, `tbb` newer and `openvdb` related to that I get till ([diff](https://github.com/zhaofengli/nixpkgs/pull/2/files/a0dbc34dfe422fbefff8d6c368047d0c18ca9ab1..b928acef50b7acf3d2731edbe5d8a0016bd29986)).

Found also another issue with the same error https://github.com/prusa3d/PrusaSlicer/issues/9294

which probably talks about this [gentoo prusaslicer boost patch](https://github.com/gentoo/gentoo/blob/7502e4c9bbfca3d435ae45d900efa56ea0b9a6a5/media-gfx/prusaslicer/files/prusaslicer-2.5.0_alpha2-boost-fixes.patch). Nah the boost patch doesn't do the job and no idea who is calling `wXCStrData` lol.

```
include/boost/filesystem/detail/path_traits.hpp:495: error: call of overloaded '_check_convertible_to_path_source(const wxCStrData&)' is ambiguous
```

I'm not sure if just that patch will do the job, the prusa-slicer has no boost patch but instead patches `wxGTK32` to be compatible.

https://github.com/NixOS/nixpkgs/blob/f2bd8adf7b78d7616b52d0ef08865c7c2fcf189d/pkgs/applications/misc/prusa-slicer/default.nix#L147C46-L152
