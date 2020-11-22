From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] [20.09] gitlab: add new line to end of data.json file
Date: Sun, 22 Nov 2020 11:23:56 +0000
Message-ID: <104587.patch.5be5433384ed@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587/commits/5be5433384edb9e4a4cbe70b9f209e8509badd03
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked from commit 2cf524c825855b22c9870bb273f38424172af968)
---
 pkgs/applications/version-management/gitlab/data.json | 2 +-
 pkgs/applications/version-management/gitlab/update.py | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
index 0c6f40550f96..ca7ea78e4f7c 100644
--- a/pkgs/applications/version-management/gitlab/data.json
+++ b/pkgs/applications/version-management/gitlab/data.json
@@ -10,4 +10,4 @@
     "GITLAB_SHELL_VERSION": "13.7.0",
     "GITLAB_WORKHORSE_VERSION": "8.46.0"
   }
-}
\ No newline at end of file
+}
diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index 3db5099598a7..98d994f00038 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -117,6 +117,7 @@ def update_data(rev: str):
 
     with open(data_file_path.as_posix(), 'w') as f:
         json.dump(data, f, indent=2)
+        f.write("\n")
 
 
 @cli.command('update-rubyenv')
