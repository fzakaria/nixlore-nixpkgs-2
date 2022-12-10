From: "cyberdront" <cyberdront@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Naev build failure
Date: Sat, 10 Dec 2022 07:57:39 +0000
Message-ID: <205419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205419
X-GitHub-Login: cyberdront
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
0. add naev to configuration.nix environment.systemPackages = with pkgs; [ ... naev ...];
1. nixos-rebuild switch

### Build log
```
/nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: map.o: undefined reference to symbol 'exp@@GLIBC_2.29'
/nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:728: naev] Error 1
make[2]: *** [Makefile:891: all-recursive] Error 1
make[1]: *** [Makefile:630: all] Error 2
make: *** [Makefile:436: all-recursive] Error 1
error: builder for '/nix/store/67s7phg8hx85ixnz6vphxq3hkc88k0sy-naev-0.5.0.drv' failed with exit code 2
```

### Additional context
Only build.

### Notify maintainers
@siraben 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@BStation:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.466.596a8e828c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205419
