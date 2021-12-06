From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pluginupdate.py: support comments
Date: Mon, 06 Dec 2021 09:54:48 +0000
Message-ID: <148957.patch.c1b21b29d0b7@nixpkgs.nixlore.dev>
In-Reply-To: <148957@nixpkgs.nixlore.dev>
References: <148957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148957/commits/c1b21b29d0b7b629bd425a88f11a019eadce3cde
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when maintaining out of tree plugins, it makes it easier to swap/comment on specific plugins
---
 maintainers/scripts/pluginupdate.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index 2c2cb3b6dd36..4b87ef2f0a6a 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -401,6 +401,8 @@ def load_plugin_spec(plugin_file: str) -> List[PluginDesc]:
     plugins = []
     with open(plugin_file) as f:
         for line in f:
+            if line.startswith("#"):
+                continue
             plugin = parse_plugin_line(line)
             if not plugin.owner:
                 msg = f"Invalid repository {line}, must be in the format owner/repo[ as alias]"
