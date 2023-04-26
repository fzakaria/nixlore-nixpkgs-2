From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.textshaping on aarch64-darwin
Date: Wed, 26 Apr 2023 03:00:19 +0000
Message-ID: <228250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228250
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

rPackages.textshaping fails to build on aarch64-darwin systems. Consequently, tidyverse won't build

`nix build -f default.nix rPackages.textshaping`

### Build log

```
...
** testing if installed package can be loaded from temporary location
Error: package or namespace load failed for ‘textshaping’ in dyn.load(file, DLLpath = DLLpath, ...):
 unable to load shared object '/nix/store/hh8yxa21634787qv61iwr2hz0afm4k3w-r-textshaping-0.3.6/library/00LOCK-textshaping/00new/textshaping/libs/textshaping.so':
  dlopen(/nix/store/hh8yxa21634787qv61iwr2hz0afm4k3w-r-textshaping-0.3.6/library/00LOCK-textshaping/00new/textshaping/libs/textshaping.so, 0x0006): symbol not found in flat namespace '_fribidi_log2vis'
Error: loading failed
Execution halted
ERROR: loading failed
* removing ‘/nix/store/hh8yxa21634787qv61iwr2hz0afm4k3w-r-textshaping-0.3.6/library/textshaping’
```

I tried adding fribidi to the buildInputs, but it wasn't enough.

### Notify maintainers

@jbedo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228250
