From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.10.8 pointer being freed was not allocated
Date: Mon, 21 Nov 2022 07:51:00 +0000
Message-ID: <202155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202155
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Python 3.10.8's REPL  crashes another time with `pointer being freed was not allocated`.

```
Python 3.10.8 (main, Nov  5 2022, 22:39:44) [Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> 36./11
3.272727272727273
>>> 2022-1953
69
>>> python(1572,0x1ebe7e500) malloc: *** error for object 0x104cd3ee4: pointer being freed was not allocated
python(1572,0x1ebe7e500) malloc: *** set a breakpoint in malloc_error_break to debug
[1]    1572 abort      python
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. have Python REPL open with a few "pocket calculator" expressions
2. forget about open REPL
3. come back to computer to find segfault

I should note that this isn't happening every time.

### Expected behavior
A clear and concise description of what you expected to happen.

### Notify maintainers

@FRidh 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/6wszgsh6igfr953q3m0c30mjhnyv2gss-DarwinTools-1
  /nix/store/zla64n0bgd7mi62813ghm8268r4q3wzq-nix-info
copying path '/nix/store/6wszgsh6igfr953q3m0c30mjhnyv2gss-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/zla64n0bgd7mi62813ghm8268r4q3wzq-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(holger): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202155
