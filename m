From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: types.packages breaks with flakes
Date: Mon, 26 Apr 2021 15:56:36 +0000
Message-ID: <120752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120752
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `types.packages` uses `toDerivation`, `toDerivation` uses `builtins.storePath`, which is disallowed in pure mode (enabled in flakes).

The user just gets an error `error: builtins.storePath' is not allowed in pure evaluation mode`

One workaround is to change it to `types.path`. 

Debugging the cause is hard due to https://github.com/NixOS/nix/issues/4745

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120752
