From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: namcap
Date: Sun, 09 Jul 2023 04:05:01 +0000
Message-ID: <241911.c1627596735@nixpkgs.nixlore.dev>
In-Reply-To: <241911@nixpkgs.nixlore.dev>
References: <241911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241911#issuecomment-1627596735
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package namcap in https://github.com/NixOS/nixpkgs/pull/242319, but it seems to provide useless warnings in my system.

```console
$ ./result/bin/namcap -m ~/paru-repo/nbmerge-0.0.4-2-any.pkg.tar.zst    # NixOS host
nbmerge W: python-module-no-package-associated pkg_resources.load_entry_point ['usr/bin/nbmerge']
nbmerge W: python-module-no-package-associated nbformat.read ['usr/lib/python3.11/site-packages/nbmerge/__init__.py']
nbmerge W: python-module-no-package-associated importlib_metadata.distribution ['usr/bin/nbmerge']
nbmerge W: python-module-no-package-associated nbformat.write ['usr/lib/python3.11/site-packages/nbmerge/__init__.py']
nbmerge W: library-no-package-associated python ['usr/bin/nbmerge']
nbmerge W: dependency-not-needed jupyter-nbformat

$ namcap -m ~/paru-repo/nbmerge-0.0.4-2-any.pkg.tar.zst    # Arch container
nbmerge E: dependency-detected-not-included python-setuptools (python-modules-needed ['pkg_resources.load_entry_point'] ['usr/bin/nbmerge'])
nbmerge E: dependency-detected-not-included python-importlib-metadata (python-modules-needed ['importlib_metadata.distribution'] ['usr/bin/nbmerge'])
```

Maybe it's still better to run namcap on Arch to provide information that is actually helpful. I've already packaged devtools, which can run namcap after packaging in a clean chroot, in [Archix](https://github.com/SamLukeYes/archix/).
