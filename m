From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatgpt-retrieval-plugin: loosen redis requirement
Date: Sat, 15 Apr 2023 19:32:59 +0000
Message-ID: <226330.patch.bb9392a66318@nixpkgs.nixlore.dev>
In-Reply-To: <226330@nixpkgs.nixlore.dev>
References: <226330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226330/commits/bb9392a66318b27b67c42a17d608126a8ed5e6e3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/chatgpt-retrieval-plugin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/chatgpt-retrieval-plugin/default.nix b/pkgs/servers/chatgpt-retrieval-plugin/default.nix
index 5e8f84a4c455..8d9d57a2b2cb 100644
--- a/pkgs/servers/chatgpt-retrieval-plugin/default.nix
+++ b/pkgs/servers/chatgpt-retrieval-plugin/default.nix
@@ -24,6 +24,7 @@ python3Packages.buildPythonApplication {
       --replace 'python-dotenv = "^0.21.1"' 'python-dotenv = "*"' \
       --replace 'python-multipart = "^0.0.6"' 'python-multipart = "^0.0.5"' \
       --replace 'tiktoken = "^0.2.0"' 'tiktoken = "^0.3.0"' \
+      --replace 'redis = "4.5.1"' 'redis = "^4.5.1"' \
       --replace 'packages = [{include = "server"}]' 'packages = [{include = "server"}, {include = "models"}, {include = "datastore"}, {include = "services"}]'
 
     substituteInPlace server/main.py \
