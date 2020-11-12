From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] glibc: 2.31 -> 2.31-somethingIKnowNotWhatYet [20.09]
Date: Thu, 12 Nov 2020 02:56:29 +0000
Message-ID: <103539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103539
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry-picked (30286ebcc178aec1fb3797ba3ec88cf75feb282b)
```
commit 30286ebcc178aec1fb3797ba3ec88cf75feb282b
Author: Maximilian Bosch <maximilian@mbosch.me>
Date:   Mon Aug 10 11:25:08 2020 +0200

    glibc: 2.31 -> 2.32
    
    ChangeLog: https://sourceware.org/pipermail/libc-announce/2020/000029.html
    
    Patches removed:
    
    * `rpcgen-path.patch` is obsolete as the support for SunOS RPC has been
      removed in 2.32[1].
    
    * The vulnerabilities CVE-2020-1752[2] & CVE-2020-10029[3] are fixed in
      `glibc-2.32`[4][5], thus applying those manually isn't necessary anymore.
    
    I also added myself as second maintainer as I'm quite regularly doing
    `glibc`-related stuff in `nixpkgs`, so let's make this situation
    official.
    
    [1] https://sourceware.org/git/gitweb.cgi?p=glibc.git;a=commit;h=5500cdba4018ddbda7909bc7f4f9718610b43cf0
    [2] https://nvd.nist.gov/vuln/detail/CVE-2020-1752
    [3] https://nvd.nist.gov/vuln/detail/CVE-2020-10029
    [4] Commit 9333498794cde1d5cca518badf79533a24114b6f (CVE-2020-1752)
    [5] Commit ddc650e9b3dc916eab417ce9f79e67337b05035c (CVE-2020-10029)
```
###### Motivation for this change

See above:  #93992

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103539
base-commit: 2773910dae7562efad5ae6d46c94bb3e32b13362
