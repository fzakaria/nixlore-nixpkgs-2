From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cdparanoiaIII: disable parallel building
Date: Fri, 22 Oct 2021 09:44:38 +0000
Message-ID: <142554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142554
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually written makefile relies on inplace re-execution to build
shared and static libraries. Then built in parallel it occasionally
causes build failures when partially overwritten file gets used by
linker.

Let's disable parallel builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142554
base-commit: 992ecc024f8eb68ee59eed8e347b738e43f5ebf0
