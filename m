From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"nixos/generic-extlinux-compatible:_implemen?= =?utf-8?q?t_append_secrets_to_initrd=E2=80=A6"?=
Date: Mon, 25 Sep 2023 11:56:52 +0000
Message-ID: <257251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257251
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#240358

Was supposed to be opt-in for users of the `boot.loader.generic-extlinux-compatible`, however the change did not work as expected and the new code path was always entered because `$system/append-initrd-secrets` always exists.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257251
base-commit: f6dd5a9e30d54a7266e4a1adc770306f911d7378
