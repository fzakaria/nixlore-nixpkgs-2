From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Recursive type deprecation, again
Date: Fri, 11 Aug 2023 00:55:48 +0000
Message-ID: <248444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Very drafty retry of the reverted https://github.com/NixOS/nixpkgs/pull/99132, switching back `string` to be deprecated using `deprecationMessage`

While I could not reproduce any infinite recursion even with the original code as reported in https://github.com/NixOS/nixpkgs/pull/99132#issuecomment-832837724, the code can be improved a bunch to prevent that in any case.

Unfortunately a new `lib.types.fix` is necessary to implement this correctly, and all current recursive types should switch to that instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248444
base-commit: cf73a86c35a84de0e2f3ba494327cf6fb51c0dfd
