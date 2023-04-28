From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chatgpt-retrieval-plugin: relax fastapi constraint
Date: Fri, 28 Apr 2023 08:46:30 +0000
Message-ID: <228682.patch.751f90e3ac3f@nixpkgs.nixlore.dev>
In-Reply-To: <228682@nixpkgs.nixlore.dev>
References: <228682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228682/commits/751f90e3ac3f16e769e90dfbc520eef6dbc13257
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/chatgpt-retrieval-plugin/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/chatgpt-retrieval-plugin/default.nix b/pkgs/servers/chatgpt-retrieval-plugin/default.nix
index 8d9d57a2b2cb..b7accc881e61 100644
--- a/pkgs/servers/chatgpt-retrieval-plugin/default.nix
+++ b/pkgs/servers/chatgpt-retrieval-plugin/default.nix
@@ -9,6 +9,7 @@
 python3Packages.buildPythonApplication {
   pname = "chatgpt-retrieval-plugin";
   version = "unstable-2023-03-28";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "openai";
@@ -17,14 +18,13 @@ python3Packages.buildPythonApplication {
     hash = "sha256-fCNGzK5Uji6wGDTEwAf4FF/i+RC7ny3v4AsvQwIbehY=";
   };
 
-  format = "pyproject";
-
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace 'fastapi = "^0.92.0"' 'fastapi = ">=0.92.0"' \
       --replace 'python-dotenv = "^0.21.1"' 'python-dotenv = "*"' \
       --replace 'python-multipart = "^0.0.6"' 'python-multipart = "^0.0.5"' \
-      --replace 'tiktoken = "^0.2.0"' 'tiktoken = "^0.3.0"' \
       --replace 'redis = "4.5.1"' 'redis = "^4.5.1"' \
+      --replace 'tiktoken = "^0.2.0"' 'tiktoken = "^0.3.0"' \
       --replace 'packages = [{include = "server"}]' 'packages = [{include = "server"}, {include = "models"}, {include = "datastore"}, {include = "services"}]'
 
     substituteInPlace server/main.py \
@@ -64,7 +64,7 @@ python3Packages.buildPythonApplication {
 
   meta = with lib; {
     homepage = "https://github.com/openai/chatgpt-retrieval-plugin";
-    description = "The ChatGPT Retrieval Plugin lets you easily search and find personal or work documents by asking questions in everyday language. ";
+    description = "Tool to search and find personal or work documents by asking questions in everyday language";
     license = licenses.mit;
     maintainers = with maintainers; [ happysalada ];
   };
