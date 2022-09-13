From: "BattleCh1cken" <BattleCh1cken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin broken on nixos-unstable
Date: Tue, 13 Sep 2022 11:42:34 +0000
Message-ID: <191063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191063
X-GitHub-Login: BattleCh1cken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When installing the package tor-browser-bundle-bin it returns a 404 from curl.

### Steps To Reproduce
Steps to reproduce the behavior:
nix-shell -p tor-browser-bundle-bin

### Expected behavior
A clear and concise description of what you expected to happen.
The tor browser should install like any other package.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

Error when installing:
```
these 2 derivations will be built:
  /nix/store/3n01wl6iphvfavk2p0wvgrqhx1fd8saz-tor-browser-linux64-11.0.13_en-US.tar.xz.drv
  /nix/store/156jvbykw8vm1nwhp59z34aw0dpr2p4j-tor-browser-bundle-bin-11.0.13.drv
building '/nix/store/3n01wl6iphvfavk2p0wvgrqhx1fd8saz-tor-browser-linux64-11.0.13_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/11.0.13/tor-browser-linux64-11.0.13_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   266    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.eff.org/dist/torbrowser/11.0.13/tor-browser-linux64-11.0.13_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.calyxinstitute.org/dist/torbrowser/11.0.13/tor-browser-linux64-11.0.13_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download tor-browser-linux64-11.0.13_en-US.tar.xz from any mirror
error: builder for '/nix/store/3n01wl6iphvfavk2p0wvgrqhx1fd8saz-tor-browser-linux64-11.0.13_en-US.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://tor.calyxinstitute.org/dist/torbrowser/11.0.13/tor-browser-linux64-11.0.13_en-US.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download tor-browser-linux64-11.0.13_en-US.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/3n01wl6iphvfavk2p0wvgrqhx1fd8saz-tor-browser-linux64-11.0.13_en-US.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/156jvbykw8vm1nwhp59z34aw0dpr2p4j-tor-browser-bundle-bin-11.0.13.drv' failed to build
```
### Notify maintainers

@offlinehacker
@matejc
@thoughtpolice
@joachifm
@hax404
@KarlJoad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon), 22.11.20220911.c97e777`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(battlechicken): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191063
