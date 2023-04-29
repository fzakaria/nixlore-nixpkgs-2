From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: unstable-2022-07-19 -> unstable-2023-03-31
Date: Sat, 29 Apr 2023 21:13:58 +0000
Message-ID: <224312.c1528873826@nixpkgs.nixlore.dev>
In-Reply-To: <224312@nixpkgs.nixlore.dev>
References: <224312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224312#issuecomment-1528873826
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notices that, this seemed to stop compiling for some reason in the last month.
On a current nixos unstable, attempting to use `openroad` results in a compile issue.

I can confirm that nixpkgs at the time of this commit (8ece93e12ef5cbe59050f41c31bc8f70038e51af) this compiles on nixos x86_64.

However, at current head of nixpkgs building with `nix-build -A openroad` results in a cmake configure error, and the compilation stops.

```
...
CMake Error in src/mpl2/CMakeLists.txt:
  Imported target "ortools::ortools" includes non-existent path

    "/nix/store/9shzdd9ymr3lqfi9jmx21s038bwqwgbw-or-tools-9.4/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in src/par/CMakeLists.txt:
  Imported target "ortools::ortools" includes non-existent path

    "/nix/store/9shzdd9ymr3lqfi9jmx21s038bwqwgbw-or-tools-9.4/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

So I suspect that something changed/broken in the meantime. I don't have enough NixOS-FU yet to fully debug. It does seem that the or-tools package used to contain everything (bin, lib, include, e.g. /nix/store/73klpwa320ccy5x5mn14m00v5w03x51x-or-tools-9.4), but these days the are separated; there is
a `/nix/store/9shzdd9ymr3lqfi9jmx21s038bwqwgbw-or-tools-9.4` which contains the binaries and libraries, and there is 
`/nix/store/zv86mnips2bjyhllxy7gz4mqvidx29vl-or-tools-9.4-dev`, which contains the includes and the cmake configuration.

Maybe the package has to be configured to pick up the `or-tools.dev` ?
