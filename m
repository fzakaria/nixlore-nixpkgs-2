From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 16:30:11 +0000
Message-ID: <244187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Introduces a new function to `lib`:

- `lib.attrsets.mergeAttrsList :: [ Attrs ] -> Attrs`: Merge a list of attribute sets together using the `//` operator. The result is the same as `foldl mergeAttrs { }`, but the performance is better.

Underneath the list is merged in a binary tree style.

This is motivated by needing an efficient such operation for the implementation of [RFC 140](https://github.com/NixOS/rfcs/pull/140), see https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263000645

###### Things done
- [x] Docs
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244187
base-commit: a5f8a0908cd813f159fa4826e637482cca00b18b
