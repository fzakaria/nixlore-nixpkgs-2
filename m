From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shiboken has broken pkgconfig file
Date: Sat, 18 Dec 2021 14:37:58 +0000
Message-ID: <151197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151197
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
shiboken's pkgconfig file lists a directory as a library:

```
Libs: /nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6/lib -L${libdir} -lshiboken.cpython-39-x86_64-linux-gnu
```

This originates from setting PYTHON3_LIBRARY to a directory instead of the library during build.

### Notify maintainers
@jnetod @jonringer 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rc7i07hxpz6h2a892x7pyzm0z6pw4gs4-nix-info
copying path '/nix/store/rc7i07hxpz6h2a892x7pyzm0z6pw4gs4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7-zen-local+, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(shui): `"nixpkgs-22.05pre338928.45a3f9d7725"`
 - nixpkgs: `/home/shui/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151197
