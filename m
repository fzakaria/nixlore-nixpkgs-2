From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: Add a way to remove an option with `structuredExtraConfig` override
Date: Mon, 02 Jan 2023 01:44:49 +0000
Message-ID: <208701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208701
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not a first time I encounter a situation where a config change in https://github.com/NixOS/nixpkgs/blob/ed05a4b5c7b26295d8a3e26baaef0e7550688b6b/pkgs/os-specific/linux/kernel/common-config.nix causes a build to fail in some way due to e.g. clashes with my own extra config.

Unfortunately there is no obvious way to disable any of the directives added by the common-config.nix.

### Steps To Reproduce

Attempt to _remove_ any of the options added by common config by overriding them. For example add an obviously incorrect option to the `common-config.nix`, verify that the build with `ignoreConfigErrors=false;` fails, and then attempt to fix this entirely within the override.

### Expected behavior

`extraConfigOptions` should allow removing attributes from the config attributes provided by the overriden kernel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208701
