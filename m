From: "framp" <framp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl530Packages.PerconaToolkit doesn't exec (Exec format error)
Date: Wed, 24 Jun 2020 16:41:18 +0000
Message-ID: <91419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91419
X-GitHub-Login: framp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Executables in perl packages (such as PerconaToolkit) have an interpreter line filled with imports directives which make the interpreter line very long and cause them not to run

**To Reproduce**
Steps to reproduce the behavior:
1. Add `pkgs.perl530Packages.PerconaToolkit` to your `systemPackages`
2. Run `pt-online-schema-change`
```
Failed to execute process '/run/current-system/sw/bin/pt-online-schema-change'. Reason:
exec: Exec format error
The file '/run/current-system/sw/bin/pt-online-schema-change' is marked as an executable but could not be run by the operating system.
```
**Expected behavior**
I would expect the script to run.

**Screenshots**
The first line of pt-online-schema-change is:
```
#!/nix/store/m5ajgnzp2512na31brwfmydwk3l1gawb-coreutils-8.31/bin/env perl -I/nix/store/5mkw2nn6ghpadr95hic5l84vfp5xyana-perl-5.30.2/lib/perl5/site_perl -I/nix/store/0in5y8h75x284jvqkpkvpqmcvwvqqifl-perl5.30.2-DBD-mysql-4.050/lib/perl5/site_perl -I/nix/store/7hxdb03153carm8d1aigc9r7d6kfwrlr-perl5.30.2-DBI-1.642/lib/perl5/site_perl -I/nix/store/s8zc1417pn70cxi07gqakyf5rp4jqhf6-perl5.30.2-IO-Socket-SSL-2.066/lib/perl5/site_perl -I/nix/store/qw07vlklbdxym09ss93kqh18bhhpih29-perl5.30.2-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/kjrqbl98gz51yj2m591cbaasgg85h21l-perl5.30.2-Net-SSLeay-1.88/lib/perl5/site_perl -I/nix/store/ig4z55c21scrh7pfvlhqlwr1f62zlars-perl5.30.2-TermReadKey-2.38/lib/perl5/site_perl -I/nix/store/5mkw2nn6ghpadr95hic5l84vfp5xyana-perl-5.30.2/lib/perl5/site_perl -I/nix/store/0in5y8h75x284jvqkpkvpqmcvwvqqifl-perl5.30.2-DBD-mysql-4.050/lib/perl5/site_perl -I/nix/store/7hxdb03153carm8d1aigc9r7d6kfwrlr-perl5.30.2-DBI-1.642/lib/perl5/site_perl -I/nix/store/s8zc1417pn70cxi07gqakyf5rp4jqhf6-perl5.30.2-IO-Socket-SSL-2.066/lib/perl5/site_perl -I/nix/store/qw07vlklbdxym09ss93kqh18bhhpih29-perl5.30.2-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/kjrqbl98gz51yj2m591cbaasgg85h21l-perl5.30.2-Net-SSLeay-1.88/lib/perl5/site_perl -I/nix/store/ig4z55c21scrh7pfvlhqlwr1f62zlars-perl5.30.2-TermReadKey-2.38/lib/perl5/site_perl -I/nix/store/5mkw2nn6ghpadr95hic5l84vfp5xyana-perl-5.30.2/lib/perl5/site_perl -I/nix/store/0in5y8h75x284jvqkpkvpqmcvwvqqifl-perl5.30.2-DBD-mysql-4.050/lib/perl5/site_perl -I/nix/store/7hxdb03153carm8d1aigc9r7d6kfwrlr-perl5.30.2-DBI-1.642/lib/perl5/site_perl -I/nix/store/s8zc1417pn70cxi07gqakyf5rp4jqhf6-perl5.30.2-IO-Socket-SSL-2.066/lib/perl5/site_perl -I/nix/store/qw07vlklbdxym09ss93kqh18bhhpih29-perl5.30.2-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/kjrqbl98gz51yj2m591cbaasgg85h21l-perl5.30.2-Net-SSLeay-1.88/lib/perl5/site_perl -I/nix/store/ig4z55c21scrh7pfvlhqlwr1f62zlars-perl5.30.2-TermReadKey-2.38/lib/perl5/site_perl -I/nix/store/5mkw2nn6ghpadr95hic5l84vfp5xyana-perl-5.30.2/lib/perl5/site_perl -I/nix/store/0in5y8h75x284jvqkpkvpqmcvwvqqifl-perl5.30.2-DBD-mysql-4.050/lib/perl5/site_perl -I/nix/store/7hxdb03153carm8d1aigc9r7d6kfwrlr-perl5.30.2-DBI-1.642/lib/perl5/site_perl -I/nix/store/s8zc1417pn70cxi07gqakyf5rp4jqhf6-perl5.30.2-IO-Socket-SSL-2.066/lib/perl5/site_perl -I/nix/store/qw07vlklbdxym09ss93kqh18bhhpih29-perl5.30.2-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/kjrqbl98gz51yj2m591cbaasgg85h21l-perl5.30.2-Net-SSLeay-1.88/lib/perl5/site_perl -I/nix/store/ig4z55c21scrh7pfvlhqlwr1f62zlars-perl5.30.2-TermReadKey-2.38/lib/perl5/site_perl -I/nix/store/5mkw2nn6ghpadr95hic5l84vfp5xyana-perl-5.30.2/lib/perl5/site_perl -I/nix/store/0in5y8h75x284jvqkpkvpqmcvwvqqifl-perl5.30.2-DBD-mysql-4.050/lib/perl5/site_perl -I/nix/store/7hxdb03153carm8d1aigc9r7d6kfwrlr-perl5.30.2-DBI-1.642/lib/perl5/site_perl -I/nix/store/s8zc1417pn70cxi07gqakyf5rp4jqhf6-perl5.30.2-IO-Socket-SSL-2.066/lib/perl5/site_perl -I/nix/store/qw07vlklbdxym09ss93kqh18bhhpih29-perl5.30.2-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/kjrqbl98gz51yj2m591cbaasgg85h21l-perl5.30.2-Net-SSLeay-1.88/lib/perl5/site_perl -I/nix/store/ig4z55c21scrh7pfvlhqlwr1f62zlars-perl5.30.2-TermReadKey-2.38/lib/perl5/site_perl -I/nix/store/j9swz4mqx7rsb5y54a8gaaz6bhdzwqvi-perl5.30.2-Percona-Toolkit-3.0.12/lib/perl5/site_perl
```
**Additional context**
This is not working because the interpreter line contains all the imports.
If the interpreter line is < 512 (mac os limit for the interpreter line) it works.

Maybe we should look into another solution to include perl imports?

**Notify maintainers**
/cc @Izorkin

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(framp): `"darwin, nixpkgs-20.09pre228453.dcb64ea42e6"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/framp/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: 
 - perl530Packages.PerconaToolkit
 - I assume any other perl script exposed as an executable with a long enough import list
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91419
