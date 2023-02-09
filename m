From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cppcheck "Failed to load std.cfg"
Date: Thu, 09 Feb 2023 08:05:51 +0000
Message-ID: <215462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215462
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `cppcheck` with the `--std` option errors out:

``` console
$ cppcheck --std=c++20 ./src
…
Failed to load std.cfg. Your Cppcheck installation is broken, please re-install.
The Cppcheck binary was compiled without FILESDIR set.
Either the std.cfg should be available in /nix/store/mw3r6vcf8jqbiixq6d6z44lvjfxkg4xk-cppcheck-2.10/bin/cfg
or the FILESDIR should be configured. [failedToLoadCfg]
```

Seems it is trying to find configuration files inside the `bin` directory but the configuration files are available inside

    /nix/store/mw3r6vcf8jqbiixq6d6z44lvjfxkg4xk-cppcheck-2.10/share/cppcheck/cfg

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the command above.

### Expected behavior

Cppcheck runs successfully.

### Notify maintainers

@joachifm 

### Metadata

Tested with cppcheck from Nixpkgs rev fab09085df1b60d6a0870c8a89ce26d5a4a708c2.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/82hffg3k242whzz4ipxvjif6mkgk250i-ml9lxsmpsn6287h8wv5valam7iwnsmwa-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215462
