From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.vty fails with pkgsStatic due to terminfo dependency
Date: Mon, 25 Jul 2022 07:21:53 +0000
Message-ID: <182785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182785
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to build my application with `pkgsStatic`. This fails because I am depending on `vty`, which gives me an error about the `terminfo` dependency:
```
Configuring vty-5.33...

Setup: Encountered missing or private dependencies:
terminfo >=0.3 && <0.5
```
I can fix this via:
```
    hp = nixpkgs.pkgsStatic.haskellPackages.override {
      overrides = self: super: {
        vty = (super.vty.override {
          terminfo = super.terminfo_0_4_1_5;
        });
      };
    };
```
Thanks @cdepillabout for figuring this out!

I'm using the latest master from yesterday: https://github.com/NixOS/nixpkgs/archive/28e2fa05340c0c20f16edddc51c5e953adf659b3.tar.gz

I'd assume to reproduce this, you can just create a derivation that depends on `vty`.

### Notify maintainers

@NixOS/haskell

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-39-generic, Ubuntu, 22.04 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(pmidden): `"home-manager, nixgl, nixpkgs-22.11pre393322.e2b34f0f11e"`
 - nixpkgs: `/home/pmidden/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182785
