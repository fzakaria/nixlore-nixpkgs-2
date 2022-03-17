From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix profile install .#libzip fails because there is no folder matching the "dev" output
Date: Thu, 17 Mar 2022 16:24:25 +0000
Message-ID: <164610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164610
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

on nixpkgs b10adca6c87b78f2c6b2324474259087c3361cc1 with nix 2.7.0
```
nix profile install .#libzip    
error: opening directory '/nix/store/3cxqmjp211rj1qyr7ys87cyli9fx21n6-libzip-1.8.0-dev': No such file or directory
```
because pkgs/development/libraries/libzip/default.nix contains ` outputs = [ "out" "dev" "man" ];` and the dev folder doesn't exist.

If I remove the "dev" output then it works again. I can send a PR for that but I wonder if we shouldn't add some systematic check or workaround to avoid having the warning/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164610
