From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: validate /etc/tmpfiles.d content
Date: Wed, 22 Dec 2021 20:45:37 +0000
Message-ID: <151826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151826
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I often do mistakes in systemd.tmpfiles.rules, and when I do, they can go unnoticed for some time.
So I wanted to have some build time validation. But systemd-tmpfiles has no config-validation command line switch, so I used the following trick: by passing `--exclude-prefix=/` I can have systemd-tmpfiles parse the config file but not do anything.
I turns out systemd-tmpfile is quite permissive: for example, it allows any number of argument after `$letter $file`, including missing mandatory arguments and extra arguments to letters that don't accept any. When this happens, it simply ignores the rule and returns 0. In the end this only catches very few kind of errors:
* non existing letters
* non absolute files
and not much more.
We could detect more errors by parsing warning messages (for example `e /file - - - - something_unexpected` generates a warning), but this would be fragile, and there are false positives as systemd-tmpfiles tries to resolve users inside the sandbox. Overall I'm kind of underwhelmed, and it might make sense to not merge this at all.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151826
base-commit: e8e6baf7fc40f91e4d1028e873517cae1a566070
