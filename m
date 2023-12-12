From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Tue, 12 Dec 2023 18:12:42 +0000
Message-ID: <232136.c1852564311@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#issuecomment-1852564311
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixpkgs-review, build seems to be failing on many kernel versions:
```
error: builder for '/nix/store/ya78kcd8c97i2g78p6z0xazhaiy1fslw-gasket-1.0-18-unstable-2023-09-05.drv' failed with exit code 2;
       last 10 log lines:
       > mkdir: cannot create directory '/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/build/.tmp_991': Permission denied
       > mkdir: cannot create directory '/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/build/.tmp_999': Permission denied
       > mkdir: cannot create directory '/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/build/.tmp_1016': Permission denied
       > mkdir: cannot create directory '/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/build/.tmp_1024': Permission denied
       > mkdir: cannot create directory '/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/build/.tmp_1050': Permission denied
       > /nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash: line 1: /nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/source/modules.order: Permission denied
       > make[3]: *** [/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/source/scripts/Makefile.build:462: /nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/source/modules.order] Error 1
       > make[2]: *** [/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/source/Makefile:1565: _module_/nix/store/m6bmrz149b72jpwr8r0skpld758safnn-linux-4.19.297-dev/lib/modules/4.19.297-hardened1/source] Error 2
       > make[1]: *** [Makefile:153: sub-make] Error 2
       > make: *** [Makefile:24: __sub-make] Error 2
```
