From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus: fix build when all service discovery plugins are disabled
Date: Fri, 13 May 2022 15:01:28 +0000
Message-ID: <172871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172871
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c6fae8bb0e343c067643f49feb5994102b615597, when all discovery
plugins are disabled, the postPatch phase contains shell code like

> ( ) > plugins.yml

which is invalid syntax. So make sure there's always at least
one statement for the subshell, giving the expected empty file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172871
base-commit: ba34f8c09f10624b009b2999c4390ac2e88dafb9
