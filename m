From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell major version alias
Date: Wed, 13 Jan 2021 08:56:17 +0000
Message-ID: <109257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109257
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently we can access ghc and haskell packaging using either:

- An arbitrary version (the "current" one) using either `ghc` or `haskellPackages`
- A precise version, including minor version number, using for example `ghc.compiler.ghc8103` and `haskell.packages.ghc8103`.

The problem with this approach is that:

- binary caches may only provides cached version for the "latest" minor version. for example, if `ghc8101`, `ghc8102` and `ghc8103` exists, there may only be cached version for `ghc8103`.
- user may want to depend on a specific "major" version of GHC, for example `ghc 8.10` (i.e. `ghc810x`) and update "automatically" to the latest "minor" version available.

**Expected behavior**

I propose to introduce aliases for major ghc version. for example, `ghc810x` -> `ghc8103`.

However, a "safety" mecanism must be introduced in nixpkgs in order to ensure that the alias stays in sync.

**Notify maintainers**

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109257
