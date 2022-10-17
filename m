From: "nektro" <nektro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin: install fails, upstream url used returns 404
Date: Mon, 17 Oct 2022 23:39:22 +0000
Message-ID: <196491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196491
X-GitHub-Login: nektro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p tor-browser-bundle-bin`

### Expected behavior
Dropped into a shell where tor browser is available

### Actual behavior
```
[meghan@nixos:~]$ nix-shell -p tor-browser-bundle-bin
these 3 derivations will be built:
  /nix/store/wl1i6c88z39zxaz34ixzx7ifjl6bj3l9-tor-browser-linux64-11.0.15_en-US.tar.xz.drv
  /nix/store/wmiy5ksvcvjiacdzsjh40wg0f05nb93r-torbrowser.desktop.drv
  /nix/store/758z24p3714in97n9wv1x9pmh2p0bmnb-tor-browser-bundle-bin-11.0.15.drv
these 2 paths will be fetched (0.06 MiB download, 0.26 MiB unpacked):
  /nix/store/a1r4h0s09ac3d7dm83rwrqglzwwrizdy-desktop-file-utils-0.26
  /nix/store/s4lc2mm29apbmihbz3szx27v7hmj7jbl-graphene-hardened-malloc-11
copying path '/nix/store/s4lc2mm29apbmihbz3szx27v7hmj7jbl-graphene-hardened-malloc-11' from 'https://cache.nixos.org'...
copying path '/nix/store/a1r4h0s09ac3d7dm83rwrqglzwwrizdy-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
building '/nix/store/wl1i6c88z39zxaz34ixzx7ifjl6bj3l9-tor-browser-linux64-11.0.15_en-US.tar.xz.drv'...
building '/nix/store/wmiy5ksvcvjiacdzsjh40wg0f05nb93r-torbrowser.desktop.drv'...
/nix/store/byz3fqqgxzw2czjm8yh7kfawjk3qn4d5-torbrowser.desktop/share/applications/torbrowser.desktop: hint: value item "Security" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: Settings, or System

trying https://dist.torproject.org/torbrowser/11.0.15/tor-browser-linux64-11.0.15_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   266    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.eff.org/dist/torbrowser/11.0.15/tor-browser-linux64-11.0.15_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.calyxinstitute.org/dist/torbrowser/11.0.15/tor-browser-linux64-11.0.15_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download tor-browser-linux64-11.0.15_en-US.tar.xz from any mirror
error: builder for '/nix/store/wl1i6c88z39zxaz34ixzx7ifjl6bj3l9-tor-browser-linux64-11.0.15_en-US.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://tor.calyxinstitute.org/dist/torbrowser/11.0.15/tor-browser-linux64-11.0.15_en-US.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download tor-browser-linux64-11.0.15_en-US.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/wl1i6c88z39zxaz34ixzx7ifjl6bj3l9-tor-browser-linux64-11.0.15_en-US.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/758z24p3714in97n9wv1x9pmh2p0bmnb-tor-browser-bundle-bin-11.0.15.drv' failed to build
```

### Notify maintainers
@offline @matejc @thoughtpolice @joachifm @hax404 @KarlJoad

### Metadata
```
[meghan@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.05 (Quokka), 22.05.1543.71d7a4c037d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196491
