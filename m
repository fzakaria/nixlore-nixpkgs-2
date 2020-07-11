From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JRuby should apply same Ruby patch to change default GEM_HOME
Date: Sat, 11 Jul 2020 17:54:15 +0000
Message-ID: <92948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92948
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing JRuby -- the GEM_HOME when unset is set to `Gem.default_dir` which is the installation directory (i.e .nix-store). Since the _nix-store_ is unwritable; you cannot install gems.

The MRI Ruby derivation (https://github.com/NixOS/nixpkgs/pull/18792/files#diff-85fd4254e3d7deeb4363924572d34f7cR94-R101) applies a patch which changes the default GEM_HOME to the user directory (https://github.com/zimbatm/rubygems/compare/v2.6.6...v2.6.6-nix.patch)

**To Reproduce**
Steps to reproduce the behavior:
1.nix-env -i jruby
2.gem install rake

```
Fetching: rake-13.0.1.gem (100%)
ERROR:  While executing gem ... (Gem::FilePermissionError)
    You don't have write permissions for the /nix/store/65c2kq78f7w21xy4pmpx98w099j221l5-jruby-9.2.9.0/lib/ruby/gems/shared directory.
```

**Expected behavior**
The gem should be installed.

**Notify maintainers**
@r-ryantm
@ryantm 
@Mic92 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.14-1rodete2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(fmzakari): `"home-manager, nixpkgs-20.09pre228165.00df2371122"`
 - nixpkgs: `/home/fmzakari/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: jruby
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92948
