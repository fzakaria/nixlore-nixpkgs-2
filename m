From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: Fix setup-hook addNodePath quoting
Date: Fri, 11 Mar 2022 19:06:35 +0000
Message-ID: <163694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The argument to `addNodePath` previously wasn't being quoted, leading to problems when the argument contains characters interpreted specially by bash, which was happening for me in a usage of [npmlock2nix](https://github.com/nix-community/npmlock2nix).

Ping @svanderburg @Radvendii @0xSbock

###### Things done

- [x] Confirmed that this fixes the problem
- [ ] Rebuilt all changed packages -> No because it includes chromium which takes forever to build and this change can't cause any breakages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163694
base-commit: fcc7311dc7567993a6ef84d61a2fbd4532bbabda
