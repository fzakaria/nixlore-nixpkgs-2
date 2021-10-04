From: "kinnison" <kinnison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-python.python no longer works due to lttng update
Date: Mon, 04 Oct 2021 10:48:35 +0000
Message-ID: <140469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140469
X-GitHub-Login: kinnison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to use the `ms-python.python` extension for vscode from nixos-unstable I get a failure to build the extension because it contains binaries linked to `liblttng-ust.so.0` whereas the lttng version in nixos-unstable produces `liblttng-ust.so.1`.  Since this is a major SONAME update, I doubt that it can be directly substituted.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install vscode using `vscode.with-extensions.override { vscodeExtensions = [ vscode-extensions.ms-python.python ]; }`
2. notice how it fails to build the expressions because it can't find `liblttng-ust.so.0`
3. examine the lttng package in `/nix/store` and notice it has `liblttng-ust.so.1`

### Expected behavior

It should be possible to enable the extension for vscode.

### Additional context

Since the extension works in 21.05 it's likely part of this commit: https://github.com/NixOS/nixpkgs/commit/ab2501bd171f2c930ebd3f3bf6b6a1a228477a08

### Notify maintainers

@alyssais @bjornfor @jraygauthier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140469
