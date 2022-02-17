From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vim/update.py: add dummy nixpkgs_repo to shutdown pyright warnings
Date: Thu, 17 Feb 2022 11:33:12 +0000
Message-ID: <160454.patch.9d9b5b321e91@nixpkgs.nixlore.dev>
In-Reply-To: <160454@nixpkgs.nixlore.dev>
References: <160454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160454/commits/9d9b5b321e914543def772e595d78cdfdbb61568
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/pluginupdate.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index de85b88da3fd..82116d40177c 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -634,6 +634,7 @@ def update_plugins(editor: Editor, args):
 
     autocommit = not args.no_commit
 
+    nixpkgs_repo = None
     if autocommit:
         nixpkgs_repo = git.Repo(editor.root, search_parent_directories=True)
         commit(nixpkgs_repo, f"{editor.attr_path}: update", [args.outfile])
