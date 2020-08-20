From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: sh: /usr/sbin/sendmail: No such file or directory
Date: Thu, 20 Aug 2020 12:06:24 +0000
Message-ID: <95856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95856
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

If I try to use the `mail` function in `php` from the command line I get an error:
```
sh: /usr/sbin/sendmail: No such file or directory
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p php`
2. `echo "<?php mail('admin@example.org', 'test mail', 'this is a test mail');" | php`
3. `sh: /usr/sbin/sendmail: No such file or directory` is printed to console

**Expected behavior**
A clear and concise description of what you expected to happen.

`php.ini` should define `sendmail_path = ${pkgs.system-sendmail}/bin/sendmail -t -i` so `sendmail` works.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

Currently NixOS modules (`httpd`, `phpfpm`) handle this for the most part, but it would be nice to avoid duplication and have this defined once - in the package instead of modules.

**Notify maintainers**

@NixOS/php @jtojnar

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.03.2528.e69cfc351be (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixosUnstable-20.09pre237781.32b46dd897a, nixos-20.03.2528.e69cfc351be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: php
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95856
