From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Set submodule type for renamed option sets
Date: Thu, 21 Jan 2021 21:07:40 +0000
Message-ID: <110392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110392
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For renames like

```
mkAliasOptionModule [ "services" "compton" ] [ "services" "picom" ]
```

where the target is an option set (like services.picom) instead of a single option (like services.picom.enable), previously the renamed option type was unset, leading to it being `types.unspecified`.

This changes it to be `types.submodule {}` instead, which makes more sense.

- [x] Built the NixOS manual successfully and verified that `services.compton` shows `submodule` as its type

Discovered in https://github.com/NixOS/nixpkgs/issues/76184
Ping @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110392
base-commit: e61a96d70af29ace8cd78d01af66fbfa8218c018
