From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pxz: use upstream's Makefile
Date: Tue, 22 Mar 2022 12:53:01 +0000
Message-ID: <165264.c1075138055@nixpkgs.nixlore.dev>
In-Reply-To: <165264@nixpkgs.nixlore.dev>
References: <165264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165264#issuecomment-1075138055
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! After looking at upstream's Makefile, your second iteration looks good.

The version test is failing, presently, though.  For two reasons, I think:

1) Baked-in version doesn't match our `version` attribute.  This was previously injected into the build, looks like we still can by adding `"VERSION=${version}"` to `makeFlags` (just checked).

2) Apparently (?) the `--version` output drops the information about PXZ when piped to something?  With (1) change, normal output:
```
$ ./result/bin/pxz --version
Parallel PXZ 4.999.9beta+git (build 19700101)
xz (XZ Utils) 5.2.5
liblzma 5.2.5
```

Piped to `less` (or try grep'ing `pxz --version|grep PXZ` haha), the first line is missing:

```
$ ./result/bin/pxz --version |& cat
xz (XZ Utils) 5.2.5
liblzma 5.2.5
```

EDIT: this seems to happen with `--help`, etc., too, and presumably related to how for these options it prints a bit then exec's `xz`...
