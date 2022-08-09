From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] discourse: Filter out :require_name option when creating the Gemfile
Date: Tue, 09 Aug 2022 17:59:14 +0000
Message-ID: <185820.patch.f34bc06abc7a@nixpkgs.nixlore.dev>
In-Reply-To: <185820@nixpkgs.nixlore.dev>
References: <185820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185820/commits/f34bc06abc7af57dd6074d7e2a0d2dd1ca386ccb
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:require_name is internal to Discourse and Bundler throws an error
when it's passed through to the Gemfile.
---
 pkgs/servers/web-apps/discourse/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/discourse/update.py b/pkgs/servers/web-apps/discourse/update.py
index 64f374bad703..9fc14b177114 100755
--- a/pkgs/servers/web-apps/discourse/update.py
+++ b/pkgs/servers/web-apps/discourse/update.py
@@ -407,6 +407,7 @@ def update_plugins():
         gemfile_text = ''
         for line in repo.get_file('plugin.rb', rev).splitlines():
             if 'gem ' in line:
+                line = ','.join(filter(lambda x: ":require_name" not in x, line.split(',')))
                 gemfile_text = gemfile_text + line + os.linesep
 
                 version_file_match = version_file_regex.match(line)
