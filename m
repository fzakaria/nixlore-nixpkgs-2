From: "sneak" <sneak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: byobu can't find greadlink or tmux on macOS, needs coreutils-prefixed and tmux as deps to work right
Date: Sat, 26 Sep 2020 01:23:48 +0000
Message-ID: <98815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98815
X-GitHub-Login: sneak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

byobu expects `readlink` to be gnu readlink, which it isn't on macOS, will try `greadlink` if it's there (and will succeed in that case).

It's also missing `tmux` as a dependency, installing that manually fixes it.

This is very similar to #85066 I believe.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i byobu ; byobu`

**Expected behavior**

`byobu` starts

**Actual behavior**

```
nostromo:~$ byobu
readlink: illegal option -- f
usage: readlink [-n] [file ...]
usage: dirname path
usage: dirname path
nostromo:~$
```
**Screenshots**

```
nostromo:~$ nix-env -i byobu
installing 'byobu-5.133'
these paths will be fetched (0.32 MiB download, 1.00 MiB unpacked):
  /nix/store/3lns0kf91spdy3zrfnavchnqmij73hm3-byobu-5.133
  /nix/store/ipsnqi5sv7hgx9gys585g2f2071llrjc-tmux-3.1b
copying path '/nix/store/ipsnqi5sv7hgx9gys585g2f2071llrjc-tmux-3.1b' from 'https://cache.nixos.org'...
copying path '/nix/store/3lns0kf91spdy3zrfnavchnqmij73hm3-byobu-5.133' from 'https://cache.nixos.org'...
building '/nix/store/b5k1c60wx1cmzd8078knd34jvfw0q99r-user-environment.drv'...
created 5205 symlinks in user environment
nostromo:~$ byobu
readlink: illegal option -- f
usage: readlink [-n] [file ...]
usage: dirname path
usage: dirname path
nostromo:~$
```

**Additional context**

can be fixed with:

`nix-env -i nixpkgs.coreutils-prefixed`
`nix-env -i tmux`

**Notify maintainers**

@dotlambda I think?  (Sorry, not sure. New to Nix.)

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(sneak): `"nixpkgs-20.09pre242495.3c0e3697520"`
 - nixpkgs: `/Users/sneak/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98815
