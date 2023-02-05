From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang++ --print-file-name is no longer functional
Date: Sun, 05 Feb 2023 01:15:43 +0000
Message-ID: <214651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214651
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The command-line flag '--print-file-name` should return the full path to the wanted file.

Working example:
```
[nix-shell:~]$ clang++ --print-file-name='libstdc++.a'
/nix/store/sxdx80lmk4zkhb51f4x5dgqvxgmx55wl-gcc-11.3.0/lib64/gcc/x86_64-unknown-linux-gnu/11.3.0/../../../../lib64/libstdc++.a
```

This is used in some build systems (including ponyc which is broken and I am currently trying to fix).

### Steps To Reproduce
On master, note no path provided:
```
[nix-shell:~/projects]$ clang++ --print-file-name=libstdc++.a
libstdc++.a
```

### Expected behavior
The correct path should be returned:
```
[nix-shell:~]$ clang++ --print-file-name='libstdc++.a'
/nix/store/sxdx80lmk4zkhb51f4x5dgqvxgmx55wl-gcc-11.3.0/lib64/gcc/x86_64-unknown-linux-gnu/11.3.0/../../../../lib64/libstdc++.a
```

### Notify maintainers
llvm team:  @Ericson2314 @sternenseemann @lovek323 @dtzWill @primeos 

### Metadata
```console
[red@blimpofevil:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 23.05 (Stoat), 23.05pre451105.06999209d7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I have a machine that was last updated from master on Jan 2nd (3302bc3ddda) which is functional.  I'm starting to bisect, I'll update if/when I find the commit that broke it.

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214651
