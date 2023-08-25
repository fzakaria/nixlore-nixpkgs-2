From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yash: 2.54 -> 2.55
Date: Fri, 25 Aug 2023 17:24:58 +0000
Message-ID: <251361.rc1305944118@nixpkgs.nixlore.dev>
In-Reply-To: <251361.rc1305915482@nixpkgs.nixlore.dev>
References: <251361@nixpkgs.nixlore.dev> <251361.rc1305915482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251361#discussion_r1305944118
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/yash/default.nix b/pkgs/shells/yash/default.nix
> @@ -2,11 +2,11 @@
> [...]
> +  version = "2.55";
>  
>    src = fetchurl {
> -    url = "https://osdn.net/dl/yash/yash-${version}.tar.xz";
> -    hash = "sha256-RKCsHM98Os7PvqAn2MDJMPE6goBlvjGAVc4RMBU5GDk=";
> +    url = "https://github.com/magicant/yash/releases/download/${version}/yash-${version}.tar.xz";
> +    hash = "sha256-l82AnV4hazxK+uQjefG9T1CCt8FtUeKC1gpQFPvJ4fY=";
>    };

Tried switching to it, but for some reason it can't find `xgettext`:

```
xgettext -d yash -D .. -cTRANSLATORS: -f - -F --no-wrap \
        --package-name=yash --package-version=2.55 \
        --msgid-bugs-address=http://osdn.jp/projects/yash/forums/ \
        --copyright-holder='Magicant' -kgt -kNgt -kngt:1,2 --flag=sb_vprintf:1:c-format --flag=sb_printf:1:c-format --flag=malloc_vprintf:1:c-format --flag=malloc_printf:1:c-format --flag=xerror:1:c-format --flag=serror:1:c-format --flag=le_compdebug:1:c-format
/nix/store/9b4skch97sv02rwmczbxp1pwg382hv84-bash-5.2-p15/bin/bash: line 2: xgettext: command not found
```
