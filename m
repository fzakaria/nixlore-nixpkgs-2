From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Nixpkgs execution bit sensitivity
Date: Thu, 12 Oct 2023 12:14:17 +0000
Message-ID: <260672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260672
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I wasn't able to to use cache.nixos.org for my local test builds. It was initially thought that enough inputs were changed that local mass rebuilds were required, but I was only working on an application package.

After around 7 hours of debugging with @dcarosone, @lilyinstarlight and @K900, we've determined that the culprit was `ntfs-3g` (and `ntfs`, but that links to `ntfs-3g`), where it was setting execution bits in the permissions despite `noexec`. Clearly this isn't a well known problem.

I wasn't aware of this limitation for nixpkgs when I cloned it onto my data drive. Now i'm using `ntfs3`, which doesn't have the same problem.

## Proposal

Document that Nixpkgs is sensitive to file permission changes, and to avoid using filesystem drivers like `ntfs` and `ntfs-3g`.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/260672
