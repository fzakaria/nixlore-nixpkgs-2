From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etc: Force the source path to a string with context
Date: Sat, 04 Sep 2021 13:23:29 +0000
Message-ID: <136687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136687
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With this change we ensure that the source path is always within the nix
store if passed as a `path` type. This used to work until refactored in
eb7120d where the path was converted to a string (implicitly).

This caused previously working configurations that propagated files in
/etc/ with files from the local (build time) filesystem to break. They
did now contain the absolute path to the files on the build host.

This surfaced in the initrd-networking-sshd test case where the ssh key
wasn't deployed onto the hosts again. If we want to  intentionally
change this behavior we should provide an alternative, proper warnings
and a changelog entry.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
 - [x] ran the  initrd-network-ssh test before (failed) and afterwards (succeeded).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136687
base-commit: a51aa6523bd8ee985bc70987909eff235900197a
