From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php --ini has unexpected output when built with xml extension
Date: Tue, 09 Jun 2020 11:33:00 +0000
Message-ID: <89913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89913
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I noticed a warning with our new `php` build that I was hoping we might be able to dig into.

**To Reproduce**
Steps to reproduce the behavior:
1. build `php.withExtensions ({ all, enabled }: with all; [ bcmath ctype fileinfo json mbstring openssl pdo pdo_mysql tokenizer xml ])`
2. run `php` binary built from above expression: `/nix/store/zrbqc3i9fbi2znb0sb23p2j7j2xad1lh-php-with-extensions-7.4.6/bin/php --ini`

**UNexpected behavior**
A clear and concise description of what you *didn't* expect to happen.
```
PHP Warning:  Module 'xml' already loaded in Unknown on line 0
Configuration File (php.ini) Path: /nix/store/mzd7225qpg6m005fqnlhd5b97yg07dpi-php-7.4.6/lib
Loaded Configuration File:         (none)
Scan for additional .ini files in: /nix/store/zrbqc3i9fbi2znb0sb23p2j7j2xad1lh-php-with-extensions-7.4.6/lib
Additional .ini files parsed:      /nix/store/zrbqc3i9fbi2znb0sb23p2j7j2xad1lh-php-with-extensions-7.4.6/lib/php.ini
```
**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

ping @etu @talyz

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Running on a recent copy of `master`.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: php
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89913
