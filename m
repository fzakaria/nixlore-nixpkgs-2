From: "averms" <averms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lua 5.4 doesn't build with readline
Date: Fri, 15 Oct 2021 03:53:07 +0000
Message-ID: <141701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141701
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Lua 5.3 builds against readline so there is history editing support in the editor. Lua 5.4 doesn't

### Steps To Reproduce

1. `nix-shell -p lua5_4`
2. `ldd /nix/store/plwdc8jv8izqw59b0ji8ccb4nm40xq6c-lua-5.4.3/bin/lua`
3. readline is not in the output

### Why

In Lua 5.4 the Makefile target `linux` doesn't build with readline. The Makefile target `linux-readline` does. I don't know the Nix language yet, if I did I imagine this would be a pretty easy thing to submit a patch for.

### Notify maintainers

@teto 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.72-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(aman): `"nixpkgs-21.11pre320922.ee084c02040"`
 - nixpkgs: `/home/aman/.nix-defexpr/channels/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141701
