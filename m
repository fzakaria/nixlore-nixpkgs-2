From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/security/wrappers: use an assertion for the existence check
Date: Sat, 11 Jun 2022 21:25:38 +0000
Message-ID: <177336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177336
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simpler implementation of 7d8b303e3fd76ccf58cfe26348e889def3663546 that uses an assertion instead of a derivation.

`pathHasContext` seems a bit better than `hasPrefix storeDir` because it avoids a string comparison, and catches nonsense like `"foo${pkgs.hello}bar"`.

Tested success and failure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177336
base-commit: 89690dcb46558d3db0e9d01aba8a317628f5503a
