From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/utils: Let escapeSystemdPath be correct for more paths
Date: Thu, 05 May 2022 10:22:58 +0000
Message-ID: <171643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171643
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I was working with the systemd services for `networking.wireguard.interfaces.<name>.peers.*` and noticed that `utils.escapeSystemdPath` didn't escape + or =.

This commit expands the range of characters which `escapeSystemdPath` can correctly escape. It also adds some type checking, plus handling of a trailing slash, leading dot, and the special case for /.

`escapeSystemdPath` is now defined in terms of a new function `escapeSystemd`.

Some unit tests have been added to the nixos tests.

I have removed the "FIXME: slow" comment because I believe that it is less relevant now than previously. This is because `escapeSystemdPath` was last touched in 3f6d53cc972fe8bf34b5cb0184087d95c1130c1d (2012-10-13). But since then, `replaceChars` was modified to use the `replaceStrings` primop in 9cfd128a4219ba9d1d143852fdf25be0710f97f3 (2015-07-24). Is this correct, @edolstra?

Finally, I added some code comments and a `traceIf` warning for the situations where `escapeSystemdPath` still doesn't return correct results. I don't believe it's feasible to make a pure nix `escapeSystemdPath` 100% correct, nor is it really necessary. But if correctness is truly needed, then the best way is probably by adding a new builtin function to nix.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages. ⇒ I _think_ this is N/A, right?
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171643
base-commit: ba059a3392f87820ed40f49c738cbe1902039cac
