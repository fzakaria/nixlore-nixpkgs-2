From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 17 Feb 2022 17:19:24 +0000
Message-ID: <160489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Introduce `types.raw` as a type that doesn't do any nested processing for `mkIf`, `mkForce`, etc. on its values. This is useful when this processing would throw errors or where it would be too expensive (such as with package sets like nixpkgs).
- Use `types.raw` for `_module.args`'s type. This finally fixes https://github.com/NixOS/nixpkgs/issues/53458

This is split off from https://github.com/NixOS/nixpkgs/pull/132448. This is also motivated by wanting to deprecate `types.attrs` and `types.unspecified`, for which `types.attrsOf types.raw` and `types.raw` (or `types.anything`) is an adequate general replacement.

###### Things done

- [x] Wrote and ran tests
- [x] Wrote docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160489
base-commit: 67596d3fcf34ed9f8749221d0abb714069d3985b
