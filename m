From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ua-parser: 0.10.0 -> 0.15.0
Date: Sat, 02 Jul 2022 06:29:01 +0000
Message-ID: <179491.c1172845600@nixpkgs.nixlore.dev>
In-Reply-To: <179491@nixpkgs.nixlore.dev>
References: <179491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179491#issuecomment-1172845600
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates breaks the packages mentioned before.
Error log:
```
nix-build -A python3Packages.ua-parser
these 2 derivations will be built:
  /nix/store/wj1r2izkm5ycvaz642v4nyag90cbzg0f-source.drv
  /nix/store/0sldhdlhx2nvwbxnk23w7ydpdvjq67s8-python3.10-ua-parser-0.15.0.drv
resolved derivation: '/nix/store/wj1r2izkm5ycvaz642v4nyag90cbzg0f-source.drv' -> '/nix/store/y8vnvnhbabrpg7kzqfx3wzhkml30v9ic-source.drv'...
building '/nix/store/y8vnvnhbabrpg7kzqfx3wzhkml30v9ic-source.drv'...
exporting https://github.com/ua-parser/uap-python.git (rev 0.15.0) into /nix/store/g0hhpbznsrz16zayqwj77frnlq51h29m-source
Initialized empty Git repository in /nix/store/g0hhpbznsrz16zayqwj77frnlq51h29m-source/.git/
remote: Enumerating objects: 19, done.
remote: Counting objects: 100% (19/19), done.
remote: Compressing objects: 100% (14/14), done.
remote: Total 19 (delta 1), reused 9 (delta 0), pack-reused 0
Unpacking objects: 100% (19/19), 13.58 KiB | 4.52 MiB/s, done.
From https://github.com/ua-parser/uap-python
 * tag               0.15.0     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'uap-core' (https://github.com/ua-parser/uap-core) registered for path 'uap-core'
Initialized empty Git repository in /nix/store/g0hhpbznsrz16zayqwj77frnlq51h29m-source/uap-core/.git/
fatal: invalid refspec '+refs/tags/v0.15.0^{}'
remote: Enumerating objects: 30, done.
remote: Counting objects: 100% (30/30), done.
remote: Compressing objects: 100% (28/28), done.
remote: Total 30 (delta 2), reused 15 (delta 0), pack-reused 0
Unpacking objects: 100% (30/30), 820.35 KiB | 4.63 MiB/s, done.
From https://github.com/ua-parser/uap-core
 * branch            bbd43aed9a623486191a33c3af9e463e89c85f7a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/y8vnvnhbabrpg7kzqfx3wzhkml30v9ic-source.drv':
         specified: sha256-CwwVaToy5se5dZ4m1EHn8qgvprK82/Sgpos4lHedIUc=
            got:    sha256-TtOj1ZL8+4T95AgF9ErvI+0W35WQ23snFhCyCbuRjxM=
error: 1 dependencies of derivation '/nix/store/0sldhdlhx2nvwbxnk23w7ydpdvjq67s8-python3.10-ua-parser-0.15.0.drv' failed to build
```
