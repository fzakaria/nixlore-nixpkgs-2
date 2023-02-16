From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] pinnwand: Relax sqlalchemy constraint
Date: Thu, 16 Feb 2023 18:52:02 +0000
Message-ID: <216674.patch.5f642aa439ad@nixpkgs.nixlore.dev>
In-Reply-To: <216674@nixpkgs.nixlore.dev>
References: <216674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216674/commits/5f642aa439ad004ceb7157925dd4e993887cd3e9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package test and integration tests are passing and I reported that
success story upstream.
---
 pkgs/servers/pinnwand/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
index edf7255e2229..58e1e19b3f0c 100644
--- a/pkgs/servers/pinnwand/default.nix
+++ b/pkgs/servers/pinnwand/default.nix
@@ -21,6 +21,11 @@ with python3.pkgs; buildPythonApplication rec {
     poetry-core
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'sqlalchemy = "^1.4"' 'sqlalchemy = "*"'
+  '';
+
   propagatedBuildInputs = [
     click
     docutils
