From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs package org-20210519 fails to build, with a 404 error
Date: Sat, 06 Nov 2021 22:42:29 +0000
Message-ID: <144943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144943
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I noted that this version (20210519) of `org` package does not exist anymore on elpa, so elpa packages needs an update.
```sh
error: builder for '/nix/store/z36ziwphbzpww4lg0sq1bfvmi76dh4mq-org-20210519.tar.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://orgmode.org/elpa/org-20210519.tar
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   169    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download org-20210519.tar from any mirror
       For full logs, run 'nix log /nix/store/z36ziwphbzpww4lg0sq1bfvmi76dh4mq-org-20210519.tar.drv'.
error: 1 dependencies of derivation '/nix/store/2fi8z2s2fk8rv59r2dw83hs1c48h39kq-emacs-org-20210519.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m3c5gzwwp124awwmcfxpd4364yysx501-emacs-with-packages-27.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wkm34rmx1qhsx74c8y2lsm91bz6x2qzy-emacs-with-packages-27.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dz6j2s59br4cd2z3y2hnkf1qp4jciam0-emacs.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/742gy7901qmdds50igxsyy6lln58k5r1-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kl4brfwi08m9yybydffdiim3ibyn0rpr-home-manager-generation.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:

1. Try to install the emacs package above, via nixpkgs. With nixpkgs on master, run `nix-build -A emacsPackages.map.`
2. Notice that it doesn't work, giving the errors above.

### Screenshots
org versions available:
![image](https://user-images.githubusercontent.com/44469426/140625824-8bcac8fd-62bc-4ef8-904d-c1d59ce88d47.png)

### Expected behavior
I expect to my emacs config to build successfully

### Additional context
https://orgmode.org/elpa/
[Here are all my relevant nix configuration files.](https://github.com/matdsoupe/nixnad)

### Metadata
- system: `"x86_64-linux"`
 - host os: `Linux 5.14.5, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"nixos-21.11pre327669.b67e752c29f"`
 - channels(matthew): `"home-manager-21.05, nixos-21.05.2455.ad6e733d633, nixpkgs-21.05pre293964.a445f582988"`
 - channels(matdsoupe): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144943
