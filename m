From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mop: fix build on bash-5
Date: Sat, 25 Sep 2021 07:35:04 +0000
Message-ID: <139392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139392
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 33518fcb453382 "stdenv/setup.sh: fix read -N 0 for bash 5"
build started failing as:

    consumeEntire(): ERROR: Input null bytes, won't process

Let's avoid running substituteInPlace on arbitrary binary files.

Cc @happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139392
base-commit: 0435e9318dab3a2935ecab9384589833b1392bb3
