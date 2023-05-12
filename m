From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: should nix.settings.trusted-users warn about root-equivalency?
Date: Fri, 12 May 2023 04:35:17 +0000
Message-ID: <231408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231408
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The Nix manual, when [discussing the `trusted-users` setting](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-trusted-users), has a big warning:

> **Warning**
>
> Adding a user to `trusted-users` is essentially equivalent to giving that user root access to the system. For example, the user can set `sandbox-paths` and thereby obtain read access to directories that are otherwise inacessible to them.

Nothing about root-equivalency is mentioned in the documentation for the [corresponding NixOS option](https://search.nixos.org/options?channel=unstable&show=nix.settings.trusted-users).

Is this because the way things work on NixOS being a trusted-user is **not** root-equivalent? Or does it provide the same level of access (this was my impression)?

Either way, I feel like this should be called out explicitly. I see suggestions to make yourself a trusted-user fairly regularly (including automated suggestions from tools, e.g. Cachix does this).

## Proposal

The documentation for `nix.settings.trusted.users` should either have the same warning, or a note that the vulnerability that would apply to user-installed Nix doesn't apply on NixOS.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231408
