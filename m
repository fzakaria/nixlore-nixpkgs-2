From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify fails during start
Date: Sat, 11 Sep 2021 06:17:45 +0000
Message-ID: <137349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137349
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is what happens:
```console
$ spotify
/nix/store/lvshvgl4qbgcpy3xjn8cz5adrsg8xbkl-spotify-1.1.55.498.gf9a83c60/bin/.spotify-wrapped: /nix/store/4n0mq1a1y12fi4bknwgbp9ffj5a9bbk3-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/lvshvgl4qbgcpy3xjn8cz5adrsg8xbkl-spotify-1.1.55.498.gf9a83c60/bin/.spotify-wrapped)
/nix/store/6yfzd5f48b4phqhjx44gdpcc78gxvp3d-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped: /nix/store/4n0mq1a1y12fi4bknwgbp9ffj5a9bbk3-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/6yfzd5f48b4phqhjx44gdpcc78gxvp3d-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped)
/nix/store/6yfzd5f48b4phqhjx44gdpcc78gxvp3d-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped: /nix/store/4n0mq1a1y12fi4bknwgbp9ffj5a9bbk3-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/6yfzd5f48b4phqhjx44gdpcc78gxvp3d-spotify-unwrapped-1.1.55.498.gf9a83c60/share/spotify/.spotify-wrapped)
[0911/075928.956035:FATAL:gpu_data_manager_impl_private.cc(445)] GPU process isn't usable. Goodbye.
/proc/self/exe: /nix/store/4n0mq1a1y12fi4bknwgbp9ffj5a9bbk3-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
zsh: trace trap (core dumped)  spotify
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout a recent nixpkgs commit
2. Run `spotify`

For example: `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/8b0b81dab17753ab344a44c04be90a61dc55badf.tar.gz -p spotify --run spotify`

### Expected behavior
I expect spotify to start up normally.

### Screenshots
UI-wise, the following happens:
![image](https://user-images.githubusercontent.com/10352507/132938075-0899edc4-584f-4567-948a-b39b7307bcce.png)

### Notify maintainers

@edolstra @ftrvxmtrx @sheenobu @timokau @Ma27 @laMudri

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.git.74d017edb67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `""`
 - nixpkgs: `/var/src/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- spotify
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137349
