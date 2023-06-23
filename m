From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff-lsp: don't use ambient PYTHONPATH
Date: Fri, 23 Jun 2023 22:21:29 +0000
Message-ID: <239476.patch.89bb97bfe1f1@nixpkgs.nixlore.dev>
In-Reply-To: <239476@nixpkgs.nixlore.dev>
References: <239476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239476/commits/89bb97bfe1f15f3ebcd730858e1d05e90bfbb0d7
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows `ruff-lsp` to function in Python environments that contain
dependencies that would otherwise break `ruff-lsp`.
---
 pkgs/development/tools/language-servers/ruff-lsp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/language-servers/ruff-lsp/default.nix b/pkgs/development/tools/language-servers/ruff-lsp/default.nix
index 8d885ab98a2b..d3169a0191ac 100644
--- a/pkgs/development/tools/language-servers/ruff-lsp/default.nix
+++ b/pkgs/development/tools/language-servers/ruff-lsp/default.nix
@@ -53,6 +53,11 @@ buildPythonPackage rec {
   makeWrapperArgs = [
     # prefer ruff from user's PATH, that's usually desired behavior
     "--suffix PATH : ${lib.makeBinPath [ ruff ]}"
+
+    # Unset ambient PYTHONPATH in the wrapper, so ruff-lsp only ever runs with
+    # its own, isolated set of dependencies. This works because the correct
+    # PYTHONPATH is set in the Python script, which runs after the wrapper.
+    "--unset PYTHONPATH"
   ];
 
   meta = with lib; {
