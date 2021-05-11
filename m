From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: fix tests
Date: Tue, 11 May 2021 04:16:39 +0000
Message-ID: <122469.r656266710@nixpkgs.nixlore.dev>
In-Reply-To: <122469@nixpkgs.nixlore.dev>
References: <122469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122469#pullrequestreview-656266710
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for fixing this!  You can actually leave the `pytestFlagsArray` as you had it, and just add this single line.  Then it all builds:

```diff
diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index e3de451cfe1..8a5abeae786 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -44,7 +44,8 @@ buildPythonPackage rec {
     jupyter_client
     notebook
   ];
-  # pre-commit tests require a Git repository.
+  # pre-commit tests require a Git repository; other tests expect $HOME to be set.
+  HOME = "$TMPDIR";
   pytestFlagsArray = [ "--ignore-glob='tests/test_pre_commit_*.py'" ];
   pythonImportsCheck = [ "jupytext" "jupytext.cli" ];
 

```
