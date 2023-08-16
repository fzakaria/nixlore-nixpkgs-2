From: "mikelygee" <mikelygee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collision between texlive and asymptote (#29671 back from the dead?)
Date: Wed, 16 Aug 2023 05:44:01 +0000
Message-ID: <249467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249467
X-GitHub-Login: mikelygee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Having both `asymptote` and the `asymptote` package for `latex` in my `home.nix` produces the following:
```
error: builder for '/nix/store/msia59pmw2ff2pvh1ns7h58sdy0whn54-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/7ca0pf5f3dy8ijsxw41433i8739jizi0-asymptote-2.85/share/info/asymptote.info' and `/nix/store/x3aqpz5kf4gwfr71cla2fnriv4cmlc1l-texlive-combined-2022/share/info/asymptote.info'
       For full logs, run 'nix log /nix/store/msia59pmw2ff2pvh1ns7h58sdy0whn54-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/70v7qvfyniklfrjb0gqz2416pv8ny8gi-home-manager-generation.drv' failed to build
```
This sounds exactly like https://github.com/NixOS/nixpkgs/issues/29671

### Steps To Reproduce
Try to install `asymptote` and `texlive.combined.scheme-full` together.

It also occurs with  `texlive.combined.scheme-small`, if you add the `asymptote` package.

### Notify maintainers
@7c6f434c ([Michael Raskin](https://github.com/7c6f434c) <[7c6f434c@mail.ru](mailto:7c6f434c@mail.ru)>)
@veprbl  [Dmitry Kalinkin](https://github.com/veprbl) <[veprbl@gmail.com](mailto:veprbl@gmail.com)>

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/yq14d7gqbrqiygfjqmfwcipicg13sqmm-nix-info
copying path '/nix/store/yq14d7gqbrqiygfjqmfwcipicg13sqmm-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.110, NixOS, 23.05 (Stoat), 23.05.20230723.ac1acba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249467
