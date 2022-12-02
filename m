From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/strings: simplify `splitString`
Date: Fri, 02 Dec 2022 11:11:13 +0000
Message-ID: <204087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204087
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to use `unsafeDiscardStringContext` since https://github.com/NixOS/nix/commit/ee7fe64c0ac00f2be11604a2a6509eb86dc19f0a (Nix 1.8).

Also the separator can't have a context since `builtins.split` would fail, so we can assume it doesn't.

See https://github.com/NixOS/nixpkgs/pull/2883#issuecomment-45606278

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204087
base-commit: 08918f71d0942753e3442a9bff9c6fd487623611
