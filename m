From: "schickling" <schickling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: `buildFlags` is still required in some cases that are not `ldflags` or `tags`
Date: Thu, 30 Dec 2021 21:41:44 +0000
Message-ID: <152812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152812
X-GitHub-Login: schickling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building Golang modules via `buildGoModule`, the `buildFlags` option is still required in some cases that are not `ldflags` or `tags`. Currently when it's used it results in a warning:
```
trace: warning: Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`
```
My use case for the `buildFlags` option is to set `-mod=readonly` (e.g. see screenshot below)

https://user-images.githubusercontent.com/1567498/147789665-3a7ab134-3246-49c5-ab8d-d277c8594ee8.png

---

This seems to be a regression introduced with the following commits:

- https://github.com/NixOS/nixpkgs/commit/3360a376cb905ac40e77d5424089d4893e9cd157#diff-3bd7a4c69ac3233f905d7a35364e4337a30261c93ee025491538ca7236a2d2a1
- https://github.com/NixOS/nixpkgs/commit/cb7d80dcaf926a38e80044c29a8210e69f27bb80#diff-3bd7a4c69ac3233f905d7a35364e4337a30261c93ee025491538ca7236a2d2a1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152812
