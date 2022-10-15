From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sat, 15 Oct 2022 15:32:07 +0000
Message-ID: <196123.c1279767772@nixpkgs.nixlore.dev>
In-Reply-To: <196123@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#issuecomment-1279767772
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build on macos 10.15:
> 
> ```
> fixing cmake files...
> mkdir: cannot create directory 'build': File exists
> ```

This is a weird error, if you look at `pkgs/development/tools/build-managers/cmake/setup-hook.sh`

```
  if [ -z "${dontUseCmakeBuildDir-}" ]; then         
      mkdir -p "$cmakeBuildDir"                      
      cd "$cmakeBuildDir"                            
      : ${cmakeDir:=..}                              
  else                                               
      : ${cmakeDir:=.}                               
  fi                                                 
```

`mkdir -p` should not fail even if the directory exists.

Can you do `preConfigure = "set -x"` to confirm this is the `mkdir` that fails, also does `dontUseCmakeBuildDir = 1;` in the build fixes it?
