From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Sat, 08 Aug 2020 11:39:54 +0000
Message-ID: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The string returned by [`confstr(_CS_PATH)`](http://pubs.opengroup.org/onlinepubs/9699919799/functions/confstr.html), which is also the output of the command [`getconf PATH`](http://pubs.opengroup.org/onlinepubs/9699919799/utilities/getconf.html), contains a default path that is guaranteed to find (at least) all POSIX standard utilities. The current value is:

    /run/current-system/sw/bin:/bin:/usr/bin

There are two problems with this.

1. `/bin` and `/usr/bin` should be removed, as NixOS package management never puts anything there. Anything dropped in `/bin` or `/usr/bin` under the name of a standard utility would likely be bogus.

2. The default profile binaries directory is not in it. This is a problem because the default NixOS installation lacks several mandatory standard POSIX utilities. The command recommended by the system's error message for a missing command to install a missing package *foo* is `nix-env -iA nixos.foo`. When this is done as root, the corresponding binaries are installed for all users in `/nix/var/nix/profiles/default/bin`.

###### Things done

`pkgs/development/libraries/glibc/fix_path_attribute_in_getconf.patch`:
- `CS_PATH`: Replace `/bin:/usr/bin` fallback by default profile path `/nix/var/nix/profiles/default/bin`.

Fixes: https://github.com/NixOS/nixpkgs/issues/65512

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94937
base-commit: fb1b062c19b070fbc6ef07dbd46da8b3f4d87ade
