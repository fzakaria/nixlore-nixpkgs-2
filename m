From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] .github/workflows/editorconfig.yml: check indent_style
Date: Sat, 24 Oct 2020 05:37:55 +0000
Message-ID: <101530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101530
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we first started with this `editorconfig-checker` only supported disabling the indentation check, upstream has since added support for disabling `indent_size` which would allow us to check only `indent_style` (spaces vs tabs).

`indent_size` would still be a bit disruptive to enable but I think `indent_style` would be fine.

|check|errors|files in `pkgs/*`|
|---|---|---|
|Current|~700|~400|
|Current + indent_style|~2000|~550|
|Current + indent_style (with excludes)|~1400|~500|
|Current + indent_{size,style}|~60000|~1950|

I'll fix everything outside `pkgs` (`doc`, `nixos`, etc) which is an extra ~250 errors in ~20 files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101530
base-commit: ce89dd6819805b5dfdcbdadb1b896680af7e30b6
