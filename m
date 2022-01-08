From: "Dr Perceptron" <92106371+drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pluginupdate.py: make experimental feature `nix-command` explicit
Date: Sat, 08 Jan 2022 08:03:47 +0000
Message-ID: <153961.patch.539f55df445f@nixpkgs.nixlore.dev>
In-Reply-To: <153961@nixpkgs.nixlore.dev>
References: <153961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153961/commits/539f55df445f935add5765e8fb8919a8cc076456
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/pluginupdate.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index 9eabcfcebc6e..af0376213a39 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -305,7 +305,7 @@ class CleanEnvironment(object):
 
 def get_current_plugins(editor: Editor) -> List[Plugin]:
     with CleanEnvironment():
-        cmd = ["nix", "eval", "--impure", "--json", "--expr", editor.get_plugins]
+        cmd = ["nix", "eval", "--extra-experimental-features", "nix-command", "--impure", "--json", "--expr", editor.get_plugins]
         log.debug("Running command %s", cmd)
         out = subprocess.check_output(cmd)
     data = json.loads(out)
