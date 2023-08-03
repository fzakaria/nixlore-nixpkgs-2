From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Thu, 03 Aug 2023 09:41:49 +0000
Message-ID: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce `types.enumAttrs` that accepts the attribute names of the provided attribute set, and returns an option value that corresponds to the attribute value, e.g. `types.enumAttrs { "key" = "value"; ... }`, `"key"` is a valid definition, and the option value would be `"value"`.

And `types.enumWith` that performs similar convertion for the list of `{key, value}` attribute sets of any values.

###### Motivation for this change

This is useful to allow meaningful option names, that are translated to raw indexes or internal values in generated configuration.

Examples: [logLevels](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/misc/bees.nix#L9), [paths](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/networking/networkmanager.nix#L99), [attrsets](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/networking/https-dns-proxy.nix#L10).

###### Things done

- [x] Wrote type
- [x] Wrote and ran tests
- [x] Wrote docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246939
base-commit: d85f641287e4f632e9ee3708f0af6d8a41380e36
