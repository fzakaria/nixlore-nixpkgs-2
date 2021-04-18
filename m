From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU Make tests don't pass
Date: Sun, 18 Apr 2021 10:09:51 +0000
Message-ID: <119785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119785
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running the GNU Make checks failed.

1. Go to your Nixpks repo : 
```shell_session
$ cd /path/to/nixpkgs
```
2. Apply this patch : [https://gist.github.com/SCOTT-HAMILTON/13414f10638e54467a61e8c65fe93711](https://gist.github.com/SCOTT-HAMILTON/13414f10638e54467a61e8c65fe93711)
```shell_session
$ curl https://gist.githubusercontent.com/SCOTT-HAMILTON/13414f10638e54467a61e8c65fe93711/raw/1f39123549f0bb00ff90e759cf372265db367fc5/GNU-Make-make-check.patch | patch -p1
```
3. Try to build GNU Make
```shell_session
$ nix-build -A gnumake
```

**Expected behavior**
GNU Make builds

**Additional context**
The error gives : 
```
variables/INCLUDE_DIRS .................................. FAILED (1/2 passed)
[...]
1 Test in 1 Category Failed (See .diff* files in work dir for details) :-(
```

The diff file gives : `+ work/variables/INCLUDE_DIRS.mk:3: .INCLUDE_DIRS is empty`

**Notify maintainers**
@vrthra

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 20.09.3827.389249fa9b3 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3827.389249fa9b3, nixos-unstable-21.05pre269929.ff96a0fa563, nixpkgs-20.09.3124.2118cf551b9, nixpkgs-unstable-21.05pre270157.be864bbd676"`
 - channels(instanttest): `"home-manager-20.09, nixos-20.09.3332.d303eee16ce, nixpkgs-20.09, nixpkgs-unstable-21.05pre272691.04ac9dcd311"`
 - channels(scott): `"home-manager-20.09, nixos-20.09.3827.389249fa9b3, nixos-unstable-21.05pre282669.e019872af81, nixpkgs-20.09.3827.389249fa9b3, nixpkgs-unstable-21.05pre282880.5268ee2ebac, shamilton"`
 - nixpkgs: `/home/scott/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: [ gnumake ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119785
