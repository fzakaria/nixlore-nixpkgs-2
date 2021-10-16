From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: `destroy` fails for nested declarative containers
Date: Sat, 16 Oct 2021 11:43:45 +0000
Message-ID: <141867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141867
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the container configuration contains a nested declarative container, destroying the container fails due to the immuatable `var/empty` file.

#### Reproduce
```
sudo nixos-container create nested-demo --config 'containers.nested = { autoStart = true; config = {}; };'
sudo nixos-container start nested-demo
sudo nixos-container destroy nested-demo
# => rm: cannot remove '/var/lib/containers/nested-demo/var/lib/containers/nested/var/empty': Operation not permitted
# => umount: /var/lib/containers/nested-demo: not mounted
```
#### Fix
Amend the code around [this line](https://github.com/NixOS/nixpkgs/blob/0478f8b360288a4be8c71bf11e42fcaf09b8b773/pkgs/tools/virtualization/nixos-container/nixos-container.pl#L189) to also `chattr` the paths `"$root/var/lib/containers/*/var/empty"`.

cc @Ma27, @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141867
