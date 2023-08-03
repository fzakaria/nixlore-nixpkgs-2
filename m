From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maturinBuildHook assumes target path
Date: Thu, 03 Aug 2023 00:43:33 +0000
Message-ID: <246882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246882
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The maturinBuildHook appears to assume the output path for the wheel will be build/target/wheels/*.whl

In the case of docleaf the rust code lives under a subdirectory.

docleaf repo https://github.com/docleaf-labs/docleaf/tree/main
buildPythonPackage expression I wrote https://github.com/teburd/nix-flake-zephyr-dev-shell/blob/main/nix/docleaf.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone nix-flake-zephyr-dev-shell repo
2. nix develop

### Expected behavior
I think the issue is the script is not taking into account the cargoRoot attribute

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246882
