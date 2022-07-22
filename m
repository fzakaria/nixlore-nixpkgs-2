From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.combinePackages: not generating the correct dotnet binary
Date: Fri, 22 Jul 2022 18:26:32 +0000
Message-ID: <182495.c1192832965@nixpkgs.nixlore.dev>
In-Reply-To: <182495@nixpkgs.nixlore.dev>
References: <182495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182495#issuecomment-1192832965
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:  `dotnet` without `combinePackages` executes a bash file which in turn has the icu lib set:
```bash
#! /nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16/bin/bash -e
LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+':'$LD_LIBRARY_PATH':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH/':''/nix/store/818bg1vl0xv1vfrsn39v8wwra36b9k5k-icu4c-71.1/lib'':'/':'}
LD_LIBRARY_PATH='/nix/store/818bg1vl0xv1vfrsn39v8wwra36b9k5k-icu4c-71.1/lib'$LD_LIBRARY_PATH
LD_LIBRARY_PATH=${LD_LIBRARY_PATH#':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH%':'}
export LD_LIBRARY_PATH
exec -a "$0" "/nix/store/ls0rm4pwxhna5j6nawrh94qqiw57nrwl-dotnet-sdk-6.0.301/bin/.dotnet-wrapped"  "$@" 
```

However with `combinePackages`, that file is not copied, instead the actual binary is put into path.
