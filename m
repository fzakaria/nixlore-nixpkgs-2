From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Sun, 09 Jul 2023 05:22:30 +0000
Message-ID: <241951.c1627609294@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1627609294
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something’s up with icu. In the [last successful build][1], `icu-config --ldflags` did not include `-n`. When I modify the script to add `set -x`, I see the following:

```
+ echo -n '-Wl,-rpath,/nix/store/biavps1994nl4p31fgqj9zpqqn7lk2n3-icu4c-73.2/lib -L/nix/store/biavps1994nl4p31fgqj9zpqqn7lk2n3-icu4c-73.2/lib -licui18n -licuuc -licudata  '
-n -Wl,-rpath,/nix/store/biavps1994nl4p31fgqj9zpqqn7lk2n3-icu4c-73.2/lib -L/nix/store/biavps1994nl4p31fgqj9zpqqn7lk2n3-icu4c-73.2/lib -licui18n -licuuc -licudata
```

If I change the shebang from `#!/bin/sh` to `#!/bin/bash`, it stops printing the `-n`.

Shouldn’t the shebang be patched to point to the bash in the store?

[1]: https://hydra.nixos.org/build/225152242
