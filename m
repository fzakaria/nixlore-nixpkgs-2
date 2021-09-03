From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64-darwin boost159 - fail to build
Date: Fri, 03 Sep 2021 23:21:50 +0000
Message-ID: <136643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136643
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install mysql5.7 on a MacBook M1, but it fails complaining about the C compiler (clang) being too recent


### Steps to reproduce
On a machine with Apple M1 chipset, simply run: 
```
nix-env -iA nixpkgs.mysql57
```

and the output of this command will be: 

```
→ nix-env -iA nixpkgs.mysql57                                                                                                                                                                     
installing 'mysql-5.7.27'
error: assertion (with lib; (((toolset == "clang") && (! ((versionOlder  (stdenv).cc.version)  "8.0.0"))) -> (! ((versionOlder  version)  "1.69")))) failed at /nix/store/sf3lb1jxaj8gid7lyavcdn1jyp6r0bph-nixpkgs-21.11pre312229.08ef0f28e3a/nixpkgs/pkgs/development/libraries/boost/generic.nix:34:1
(use '--show-trace' to show detailed location information)
```


## Technical details

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(damien): `"darwin, home-manager, nixpkgs-21.11pre312229.08ef0f28e3a"`
 - nixpkgs: `/Users/damien/.nix-defexpr/channels/nixpkgs`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136643
