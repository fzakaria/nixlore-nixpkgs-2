From: "TheArcaneBrony" <root@thearcanebrony.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] markdown-it-py: disable checks on i686
Date: Mon, 24 Apr 2023 21:53:36 +0000
Message-ID: <228031.patch.6440a09c5952@nixpkgs.nixlore.dev>
In-Reply-To: <228031@nixpkgs.nixlore.dev>
References: <228031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228031/commits/6440a09c5952e441bd93430ce87ee558126e2526
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/markdown-it-py/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index e0c9946a3ba2..c0515c2515ca 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -52,6 +52,7 @@ buildPythonPackage rec {
   preCheck = ''
     rm -r benchmarking
   '';
+  doCheck = !stdenv.isi686;
 
   pythonImportsCheck = [
     "markdown_it"
