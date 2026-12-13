From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrl-cmakemodules: fix typo in strictDeps, fix resulting failing build
Date: Sun, 13 Dec 2026 21:22:29 +0000
Message-ID: <601596.c7680615851@nixpkgs.nixlore.dev>
In-Reply-To: <601596@nixpkgs.nixlore.dev>
References: <601596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601596#issuecomment-7680615851
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diffoscope
> 
> ```
> /nix/store/0w4d5l2f9hcrl9xwbzpg4k0sz4i8854x-jrl-cmakemodules-2.4.0
> --- result-local
> +++ result-remote
> ├── stat {}
> │ @@ -1,7 +1,7 @@
> │  
> │    Size: 66        	Blocks: 8          IO Block: 4096   symbolic link
> │  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
> │  
> │ -Modify: 2026-12-13 21:11:35.337640298 +0000
> │ +Modify: 2026-12-13 21:13:25.284308296 +0000
> │   --- result-local/share
> ├── +++ result-remote/share
> │ │   --- result-local/share/cmake
> │ ├── +++ result-remote/share/cmake
> │ │ │   --- result-local/share/cmake/jrl-cmakemodules
> │ │ ├── +++ result-remote/share/cmake/jrl-cmakemodules
> │ │ │ │   --- result-local/share/cmake/jrl-cmakemodules/fix-license.sh
> │ │ │ ├── +++ result-remote/share/cmake/jrl-cmakemodules/fix-license.sh
> │ │ │ │ @@ -1,8 +1,8 @@
> │ │ │ │ +#!/bin/sh
> │ │ │ │ -#!/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/sh
> │ │ │ │  # Copyright (C) 2008-2014 LAAS-CNRS, JRL AIST-CNRS.
> │ │ │ │  #
> │ │ │ │  # This program is free software: you can redistribute it and/or modify
> │ │ │ │  # it under the terms of the GNU General Public License as published by
> │ │ │ │  # the Free Software Foundation, either version 3 of the License, or
> │ │ │ │  # (at your option) any later version.
> │ │ │ │  #
> │ │ │ │ ├── stat {}
> │ │ │ │ │ @@ -1,7 +1,7 @@
> │ │ │ │ │  
> │ │ │ │ │ +  Size: 1394      	Blocks: 8          IO Block: 4096   regular file
> │ │ │ │ │ -  Size: 1449      	Blocks: 8          IO Block: 4096   regular file
> │ │ │ │ │  Device: 259,3	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
> │ │ │ │ │  
> │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
> │ │ │ │   --- result-local/share/cmake/jrl-cmakemodules/git-archive-all.sh
> │ │ │ ├── +++ result-remote/share/cmake/jrl-cmakemodules/git-archive-all.sh
> │ │ │ │ @@ -1,8 +1,8 @@
> │ │ │ │ +#!/bin/bash -
> │ │ │ │ -#!/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash -
> │ │ │ │  #
> │ │ │ │  # File:        git-archive-all.sh
> │ │ │ │  #
> │ │ │ │  # Description: A utility script that builds an archive file(s) of all
> │ │ │ │  #              git repositories and submodules in the current path.
> │ │ │ │  #              Useful for creating a single tarfile of a git super-
> │ │ │ │  #              project that contains other submodules.
> │ │ │ │ ├── stat {}
> │ │ │ │ │ @@ -1,7 +1,7 @@
> │ │ │ │ │  
> │ │ │ │ │ +  Size: 8187      	Blocks: 16         IO Block: 4096   regular file
> │ │ │ │ │ -  Size: 8242      	Blocks: 24         IO Block: 4096   regular file
> │ │ │ │ │  Device: 259,3	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
> │ │ │ │ │  
> │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
> ```

ig we can just do something like:
```nix
buildInputs = [ bash ];
```
?
