From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: define mutool path and localstatedir,sysconfdir
Date: Sat, 02 Oct 2021 17:34:28 +0000
Message-ID: <140302.c932789688@nixpkgs.nixlore.dev>
In-Reply-To: <140302@nixpkgs.nixlore.dev>
References: <140302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140302#issuecomment-932789688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks reasonable, should we also deal with the liblouis path here?

i fixed that in https://github.com/NixOS/nixpkgs/pull/138853

```
braille:         yes
braille tables:  /nix/store/zzppr305vbis6vl5vfqd95hxmvy14z25-liblouis-3.19.0/share/liblouis/tables
```
        
it uses pkg_config to find path so no need to specify it
```
        	if test "x$enable_braille" = xyes; then
		TABLESDIR=`$PKG_CONFIG --variable=tablesdir liblouis`
	else
		TABLESDIR=/usr/share/liblouis/tables
	fi
```
