From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foot: config not working probably
Date: Wed, 16 Dec 2020 23:05:39 +0000
Message-ID: <107072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107072
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The foot config isn't loaded at `.config/foot/foot.ini`. This can be worked around by having it instead be `.config/footrc`. However when gets errors even with the standard foot template config:
```
[user@nixos:~/.config]$ foot
info: main.c:307: version: 1.4.4
info: main.c:314: arch: x86_64
info: config.c:1061: loading configuration from /home/user/.config/footrc
 err: config.c:834: /home/user/.config/footrc:21: invalid section name: scrollback
 ```
 The config used:
 https://codeberg.org/dnkl/foot/src/branch/master/foot.ini
 
**Notify maintainers**
@sternenseemann 

**Metadata**
```
[user@nixos:~/.config]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.09.2205.65c9cc79f1d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2205.65c9cc79f1d, unstable-21.03pre257780.e9158eca70a"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107072
