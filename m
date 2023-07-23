From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prune step of npmInstallHook does not remove all unnecessary dependencies when building a workspace package
Date: Sun, 23 Jul 2023 23:40:37 +0000
Message-ID: <245115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245115
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This was noticed in #218923, but when building a workspace package with `buildNpmPackage` and there exist dependencies in the top-level `packages.json`, the `npm prune` step does not remove those dependencies even when they are unnecessary for the specific workspace being built. This led to the store path increasing in size significantly for the derivation in #218923

I'm not 100% certain if this is a bug or not, but I'm opening an issue here to track my investigation (i.e. so that I can add it to our project board)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245115
