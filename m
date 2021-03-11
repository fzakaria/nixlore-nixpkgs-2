From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unzip fails unreprroducibily in build sandbox while it succeds outside
Date: Thu, 11 Mar 2021 14:55:17 +0000
Message-ID: <115943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115943
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Given the package
```
pkgs.stdenvNoCC.mkDerivation {name="phpMyAdmin";
        src=builtins.fetchurl{
          url="https://files.phpmyadmin.net/phpMyAdmin/5.1.0/phpMyAdmin-5.1.0-all-languages.zip";
        };
        postInstall=''
          cp config{.sample,}.inc.php
        '';

    # We need unzip to build this package
    buildInputs = [ pkgs.unzip ];
    # Installing simply means copying all files to the output directory
    installPhase = "mkdir -p $out; cp -R * $out/";
  };
```
The build fails with the error `do not know how to unpack source archive /nix/store/2q7nxzb60mwiwv4gx4kd20qkjjwz2myc-phpMyAdmin-5.1.0-all-languages.zip`.
And yet when I try `unzip /nix/store/2q7nxzb60mwiwv4gx4kd20qkjjwz2myc-phpMyAdmin-5.1.0-all-languages.zip` it succeeds.
Even more weirdly this and other build involving unzip did not fail even minutes ago.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05.20210224.f6b5bfd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zfmxqr26bm36kmk22x2zsk0qbcd559qs-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115943
