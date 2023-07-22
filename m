From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 17:42:04 +0000
Message-ID: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since forgejo's release lags behind gitea a bit, the otherwise assumed feature-parity doesn't hold for the period whan gitea has already been updated, but forgejo has not.

There is an agreement to support forgejo with the nixos/gitea package, in line with forgejo's self-imposed status of drop-in compatibility with gitea: https://github.com/NixOS/nixpkgs/pull/210790#pullrequestreview-1249115932

Since the 1.19 -> 1.20 disparity window caused a temporary incompatibility - around the systemd unit becoming type `notify` - there have been discussions about supporting forgejo in a separate module.

But before conclusions are taken, maybe we can have another look at possible solutions:

- :-1: do nothing and accept that the disparity window may continue to cause tension
- :+1: fully split the modules
- ❤️ partially split the modules, with a shared base and forgejo maintainers moving common options from gitea to gitea-common
- 🚀 keep single module, when updating gitea, also update forgejo to latest compatible rc (which should be available at that point)
- :tada: Support multiple gitea versions on a module level, to cover the disparity window.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244866
