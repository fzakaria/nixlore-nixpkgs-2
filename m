From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.sources.assertEqual` for migrating source filters
Date: Fri, 24 Mar 2023 14:09:06 +0000
Message-ID: <222900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222900
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

We have upcoming changes in the source filtering library.
Lazy trees will motivate users to make changes to their source filtering expressions.
We could facilitate this by suggesting a simple process and providing a function that supports it.

1. `nix eval .#packages.foo.src`
2. `src = lib.sources.assertEqual <paste original source path here> (<new filtered source, perhaps written from scratch>)`
3. iterate and `nix eval .#packages.foo.src`. When it returns no more relevant differences, remove the `lib.assertEqualSourceFilter <path>` part.

Refs
 - https://github.com/NixOS/nix/pull/6530
 - https://github.com/NixOS/nixpkgs/pull/112083
 - possibly https://github.com/NixOS/nixpkgs/issues/210426

**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222900
