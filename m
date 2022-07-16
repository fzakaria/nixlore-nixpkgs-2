From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pydantic: fix build on darwin
Date: Sat, 16 Jul 2022 16:20:07 +0000
Message-ID: <181743.patch.a1ef6fff999d@nixpkgs.nixlore.dev>
In-Reply-To: <181743@nixpkgs.nixlore.dev>
References: <181743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181743/commits/a1ef6fff999ded36d860cb95312c044c4cbbde70
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index a1f567adcd59..d24928092f92 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -11,7 +11,8 @@
 , pythonOlder
 , typing-extensions
 # dependencies for building documentation.
-, withDocs ? (stdenv.hostPlatform == stdenv.buildPlatform)
+# docs fail to build in Darwin sandbox: https://github.com/samuelcolvin/pydantic/issues/4245
+, withDocs ? (stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.isDarwin)
 , ansi2html
 , markdown-include
 , mkdocs
