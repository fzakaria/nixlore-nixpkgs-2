From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A debugging symbol for libstdc++ doesn't seem to exist
Date: Sun, 03 Sep 2023 22:33:52 +0000
Message-ID: <253191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253191
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While following the instructions to obtain debugging symbols [1] for `libstdc++`, it's found that the GCC derivation providing this library doesn't contain the `debug` output, which probably means the derivation doesn't have `separateDebugInfo` enabled.

Since libstdc++ is used by pretty much everything written in C++, it's at least very inconvenient (if not possible) to enable debugging symbol locally, because it means recompiling every packages written in C++.

[1] https://nixos.wiki/wiki/Debug_Symbols

### Steps To Reproduce
```console
$ sudo cat /proc/`pgrep zmc|head -1`/maps | grep -F libstdc++ | head -1
7fb07e0000-7fb09e3000 r-xp 00000000 08:02 2075532                        /nix/store/px2m9rmdcp245j1sdgdrhamlk6ph182b-gcc-12.2.0-lib/lib/libstdc++.so.6.0.30

$ nix-store --query --deriver /nix/store/px2m9rmdcp245j1sdgdrhamlk6ph182b-gcc-12.2.0-lib
/nix/store/zmcqin25khzwfj288r3kcw59rknzknb6-gcc-12.2.0.drv

$ nix --extra-experimental-features nix-command show-derivation /nix/store/zmcqin25khzwfj288r3kcw59rknzknb6-gcc-12.2.0.drv | jq '.[]|.outputs.debug.path'
null

```

### Expected behavior
Something like `/nix/store/xxxxx-gcc-12.2.0-debug`.

### Additional context
This has been mentioned before on the NixOS forums. (https://discourse.nixos.org/t/libstdc-debug-symbols/13934)

### Notify maintainers
@Synthetica9 @vcunat @Ericson2314 

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05.3165.9075cba53e86`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253191
