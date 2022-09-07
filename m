From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] tree-sitter/update: factor out github url
Date: Wed, 07 Sep 2022 01:21:28 +0000
Message-ID: <190083.patch.b70140d5568a@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083/commits/b70140d5568ad90e91f9638cc7d4254dfcbec227
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/update.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 1257e099d441..d4b66f83beff 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -423,7 +423,7 @@ let
     jsonArg = json.loads(sys.argv[2])
 
 
-    def curl_args(orga, repo, token):
+    def curl_github_args(token, url):
         """Query the github API via curl"""
         yield "curl"
         if not debug:
@@ -431,7 +431,7 @@ let
         if token:
             yield "-H"
             yield f"Authorization: token {token}"
-        yield f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
+        yield url
 
 
     def curl_result(orga, repo, output):
@@ -464,7 +464,10 @@ let
         match jsonArg:
             case {"orga": orga, "repo": repo}:
                 token = os.environ.get("GITHUB_TOKEN", None)
-                curl_cmd = list(curl_args(orga, repo, token))
+                curl_cmd = list(curl_github_args(
+                    token,
+                    url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/releases/latest"
+                ))
                 if debug:
                     print(curl_cmd, file=sys.stderr)
                 out = sub.check_output(curl_cmd)
