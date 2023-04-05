From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] principia: init at unstable-2023-03-21
Date: Wed, 05 Apr 2023 23:20:22 +0000
Message-ID: <222504.rc1159117733@nixpkgs.nixlore.dev>
In-Reply-To: <222504.patch.920be30f437f@nixpkgs.nixlore.dev>
References: <222504@nixpkgs.nixlore.dev> <222504.patch.920be30f437f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222504#discussion_r1159117733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/principia/default.nix b/pkgs/games/principia/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Physics-based sandbox game";
> +    homepage = "https://principia-web.se/";
> +    downloadPage = "https://principia-web.se/download";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.fgaz ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.linux;
```
upstream seems to not support darwin

```
/nix/store/k08cg0hwsmmwbvyrz2cxddxjfvkx2zhh-Libsystem-1238.60.2/include/stdlib.h:104:18: note: expanded from macro 'RAND_MAX'
#define RAND_MAX        0x7fffffff
                        ^~~~~~~~~~
1 warning generated.
  CXXLD    principia
ld: warning: option -s is obsolete and being ignored
ld: unknown option: -O
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:2241: principia] Error 1
error: builder for '/nix/store/v92bmdss1vyqbpf9lx0yrz4ddwz9z4vi-principia-unstable-2023-03-21.drv' failed with exit code 2;
```
