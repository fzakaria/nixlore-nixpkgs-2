From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstrangle: symbol lookup error
Date: Sun, 17 Apr 2022 10:04:46 +0000
Message-ID: <169034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169034
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

libstrangle doesn't work anymore, we have the same issue reported in https://gitlab.com/torkel104/libstrangle/-/issues/47 , this prevent at least lutris to work because it's used as a dependency

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p glxinfo libstrangle`
2. `strangle -f 10 glxgears`
3. result: `glxgears: symbol lookup error: /nix/store/mwq0w8yjawm2hs19d39hykbw3s2i9dxp-libstrangle-0.1.1/lib/libstrangle/lib64/libstrangle.so: undefined symbol: __libc_dlsym`


### Expected behavior
A clear and concise description of what you expected to happen.
glxgears is shown and limited to 10 fps

### Notify maintainers
@aske 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220416.75ad56b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169034
