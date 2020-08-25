From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libsodium: feed c2hs dependency
Date: Tue, 25 Aug 2020 10:49:08 +0000
Message-ID: <96266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96266
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks haskellPackages.libsodium

Builds:
```
λ ~/git/nixpkgs/ unbreak-libsodium nix-build --no-out-link -A haskellPackages.libsodium --arg config '{ allowBroken = true; }'                  ~/git/nixpkgs
/nix/store/mp9wndxz5icwmvjf05sf5fi9if9scq5i-libsodium-1.0.18.1
```

The reason we need to do this is because the author neglected to include c2hs in build-tool-depends in the package uploaded to hackage. It's fixed in the git repo already, but this has not yet been published to hackage yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96266
base-commit: e58af79db33c167602d54fd99d66087fce285416
