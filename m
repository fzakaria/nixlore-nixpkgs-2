From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudfare-warp: auto-patchelf does not find libgcc_s
Date: Sun, 16 Apr 2023 14:23:50 +0000
Message-ID: <226479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226479
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My guess is that following commit 7553d0fe29801938bcb280bb324b579ef9016aea, some rules/paths have changed and during Cloudfare warp installation, auto-patchelf does not find the libgcc_s.so.1 file.
I've not found a similar report. Sorry if it is a duplicate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p cloudfare-warp

### Expected behavior
Cloudfare warp should install.

### Screenshots
```error: builder for '/nix/store/w61zvhcswgbcbwmalfl3ai38vb0nwnky-cloudflare-warp-2023.1.133.drv' failed with exit code 1;
       last 10 log lines:
       > auto-patchelf: 4 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/akw8vhda2yjigc16g6xfnhpzj8l6xdgx-cloudflare-warp-2023.1.133/bin/.warp-svc-wrapped
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/akw8vhda2yjigc16g6xfnhpzj8l6xdgx-cloudflare-warp-2023.1.133/bin/warp-diag
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/akw8vhda2yjigc16g6xfnhpzj8l6xdgx-cloudflare-warp-2023.1.133/bin/warp-taskbar
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/akw8vhda2yjigc16g6xfnhpzj8l6xdgx-cloudflare-warp-2023.1.133/bin/warp-cli
       > auto-patchelf failed to find all the required dependencies.
```

### Additional context
N/A

### Notify maintainers

@WolfangAukang since you're listed as the cloudfare-warp maintainer :)


### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.23, NixOS, 23.05 (Stoat), 23.05.20230410.db24d86`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226479
