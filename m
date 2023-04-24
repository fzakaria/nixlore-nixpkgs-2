From: "TheArcaneBrony" <root@thearcanebrony.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Forgot to add stdenv input
Date: Mon, 24 Apr 2023 21:53:37 +0000
Message-ID: <228031.patch.dda0b454749d@nixpkgs.nixlore.dev>
In-Reply-To: <228031@nixpkgs.nixlore.dev>
References: <228031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228031/commits/dda0b454749d7edd6fb47f95faaaa92f1ce5cbb4
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pandas` is in the `nativeCheckInputs` closure, but is marked as broken on i686, due to maintainers no longer testing on that platform.
This causes some derivations (eg. fontconfig/noto-fonts-emoji) to fail on i686.
---
 pkgs/development/python-modules/markdown-it-py/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index c0515c2515ca..38d92159f3b2 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -16,6 +16,7 @@
 , sphinx-book-theme
 , sphinx-copybutton
 , sphinx-design
+, stdenv
 , pytest-regressions
 , pytestCheckHook
 , pythonOlder
