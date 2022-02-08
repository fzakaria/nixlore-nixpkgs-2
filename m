From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge the self-deploy and auto-upgrade modules
Date: Tue, 08 Feb 2022 14:34:10 +0000
Message-ID: <158627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158627
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

PR #120940 added a service named `services.self-deploy` to automatically upgrade NixOS systems. However, this functionality already largely exists in `services.autoUpgrade`. Since we shouldn't have multiple NixOS modules that do essentially the same thing, the functionality of `services.self-deploy` should be merged into `services.autoUpgrade`.

`services.autoUpgrade` can upgrade an entire configuration from a top-level flake, or it can do `nix-channel --upgrade nixpkgs` to only upgrade the Nixpkgs repo. It currently lacks the ability to fetch a non-flake configuration repo, so if we want to retain that, we should add some options to `services.autoUpgrade` for that use case.

### Notify maintainers

@lambdadog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158627
