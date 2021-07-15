From: "jbg" <jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oath-toolkit 2.6.7 fails to build on Darwin due to lack of pam_modutil.h
Date: Thu, 15 Jul 2021 03:16:22 +0000
Message-ID: <130246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130246
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `oath-toolkit` package doesn't build on Darwin due to a dependency on `pam_modutil.h` which doesn't exist in OpenPAM:

```
checking security/pam_modutil.h usability... no
checking security/pam_modutil.h presence... no
checking for security/pam_modutil.h... no
configure: error: PAM header files not found, install libpam-dev.
configure: error: ./configure failed for pam_oath
builder for '/nix/store/vh071q2g59dqc97mshxh104kmjdjqf65-oath-toolkit-2.6.7.drv' failed with exit code 1
```

There is an [upstream issue](https://gitlab.com/oath-toolkit/oath-toolkit/-/issues/26) to potentially replace the use of functions from `pam_modutil.h` with something else on platforms where it doesn't exist.

Based on [this](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/tools/security/oath-toolkit/default.nix#L3), I think the intention is not to use PAM on Darwin anyway:

```nix
let
  securityDependency =
    if stdenv.isDarwin then xmlsec
    else pam;
```

So a reasonable fix could be simply to pass `--disable-pam` when building on Darwin, which solves the build failure.

**Notify maintainers**
@schnusch 

**Metadata**
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels: `"nixpkgs-21.11pre301805.dac74fead87"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130246
