From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] factorio: Deal with 'demo' not being set for 'experimental'
Date: Sun, 17 Oct 2021 20:54:12 +0000
Message-ID: <142027.patch.0a091e470a93@nixpkgs.nixlore.dev>
In-Reply-To: <142027@nixpkgs.nixlore.dev>
References: <142027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142027/commits/0a091e470a93f98e0931a0596cc56a49b266b5e4
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/update.py | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/games/factorio/update.py b/pkgs/games/factorio/update.py
index 38fea8dfb4bc..2f4456942265 100755
--- a/pkgs/games/factorio/update.py
+++ b/pkgs/games/factorio/update.py
@@ -87,6 +87,16 @@ def generate_our_versions(factorio_versions: FactorioVersionsJSON) -> OurVersion
         if not factorio_versions[rc.name]:
             factorio_versions[rc.name] = factorio_versions['stable']
 
+    # Sometimes, factorio.com's API just doesn't advertise a demo version for experimental
+    if 'demo' not in factorio_versions['experimental']:
+        logging.debug("No 'demo' release in 'experimental' channel.")
+
+        if factorio_versions['experimental']['alpha'] == factorio_versions['stable']['alpha']:
+            logging.debug("'experimental' is the same as 'stable', setting 'demo' from it.")
+            factorio_versions['experimental']['demo'] = factorio_versions['stable']['demo']
+        else:
+            logging.error("'experimental' isn't the same version as 'stable' and doesn't have a 'demo' release.")
+
     for system in SYSTEMS:
         for release_type in RELEASE_TYPES:
             for release_channel in RELEASE_CHANNELS:
