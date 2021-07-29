From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dejavu-fonts-full` is broken (`Can't locate Font/TTF/Font.pm`)
Date: Thu, 29 Jul 2021 13:52:57 +0000
Message-ID: <131956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131956
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
After upgrading from nixpkgs commit `6cc55fd6380dd892f1d41ba7d07efa2a813d38fe` (e.g. to me last known working version) to `a3c5343fe6908f62bc5c68b9e34ad3491491c9fd` (first known broken version), `dejavu-fonts-full` stopped compiling.
```
dejavu-fonts-full> install -d build/
dejavu-fonts-full> scripts/generate.pe tmp/DejaVuMathTeXGyre.sfd
dejavu-fonts-full> Copyright (c) 2000-2020. See AUTHORS for Contributors.
dejavu-fonts-full>  License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
dejavu-fonts-full>  with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
dejavu-fonts-full>  Version: 20201107
dejavu-fonts-full>  Based on sources from 2020-11-07 00:00 UTC-D.
dejavu-fonts-full> mv tmp/DejaVuMathTeXGyre.sfd.ttf build/DejaVuMathTeXGyre.ttf
dejavu-fonts-full> scripts/ttpostproc.pl build/DejaVuMathTeXGyre.ttf
dejavu-fonts-full> Can't locate Font/TTF/Font.pm in @INC (you may need to install the Font::TTF::Font module) (@INC contains: /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/site_perl/5.34.0 /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/site_perl /nix/store/64lf8yqpaghgsyarmzna6qlj7qa982b7-perl5.32.1-IO-String-1.08/lib/perl5/site_perl /nix/store/klbacmjjx5afwh3h9z7j3pyaf2pcy6j0-perl5.32.1-Font-TTF-1.06/lib/perl5/site_perl /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/site_perl/5.34.0 /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi /nix/store/y6gfcnz9iry269gfpjk6zvgsakn0gva9-perl-5.34.0/lib/perl5/5.34.0) at scripts/ttpostproc.pl line 9.
dejavu-fonts-full> BEGIN failed--compilation aborted at scripts/ttpostproc.pl line 9.
dejavu-fonts-full> make: *** [Makefile:101: build/DejaVuMathTeXGyre.ttf] Error 2
error: builder for '/nix/store/2pka6zvb48vwf1bxkvmrp3a6qbrcxn5s-dejavu-fonts-full-2.37.drv' failed with exit code 2
```
### Steps To Reproduce
Checkout the second commit from above and try to build the `dejavu-fonts` attribute.

### Expected behavior
`dejavu-fonts-full` should compile successfully.

### Additional context
```
substituters = https://cache.ngi0.nixos.org/
experimental-features = nix-command ca-derivations ca-references flakes
```
### Notify maintainers
None.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.50, NixOS, 21.11.20210719.6cc55fd (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210720_dd7bcf3`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - dejavu-fonts
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131956
