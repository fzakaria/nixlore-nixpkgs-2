From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim compiles against Lua 5.1 instead of luajit on aarch64-darwin
Date: Fri, 02 Jul 2021 08:04:23 +0000
Message-ID: <128959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128959
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have an overlay to install neovim from a recent commit. When you use that overlay on a intel macbook neovim is compiled against luajit 2.1.0-beta3 while the same derivation on an M1 macbook compiles against Lua 5.1. I tried checking why that might be given it's the same exact overlay and luajit seems to compile just fine on aarch64 but I am afraid my nix skills weren't good enough.

**To Reproduce**

1. Install neovim with the following overlay:
```
self: super: {
  neovim-unwrapped = super.neovim-unwrapped.overrideAttrs (oldAttrs: {
    version = "master";
    src = super.fetchFromGitHub {
      owner = "neovim";
      repo = "neovim";
      rev = "5aaa1a1c0473d9e9ac824201f92ec65e190beeb7";
      sha256 = "0nnw1gmfligzfkwlnbi1psz945ifqs2rpvf9ciq082l4y9abcp8m";
    };
    buildInputs = oldAttrs.buildInputs ++ [ super.tree-sitter ];
  });
}
```

2. Start neovim
3. Issue the command `:version`

On intel you will see:

```
NVIM v0.5.0-dev
Build type: Release
LuaJIT 2.1.0-beta3
Compilation:
Compiled by dbarroso
```

While on arm:

```
NVIM v0.5.0-dev
Build type: Release
Lua 5.1
Compilation:
Compiled by dbarroso
```

Main issue is that lots of nvim plugins require luajit and don't work with lua 5.1

**Expected behavior**

neovim should be compiled against luajit.

**Screenshots**

N/A

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@manveru @rvolosatovs @ma27

**Metadata**

Intel:

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.13`
 - channels(dbarroso): `"darwin, home-manager, nixpkgs-21.11pre299378.db6e089456c"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/dbarroso/.nix-defexpr/channels/nixpkgs`
 ```

Arm:

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(dbarroso): `"darwin, home-manager, nixpkgs-21.11pre299378.db6e089456c"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/dbarroso/.nix-defexpr/channels/nixpkgs
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128959
