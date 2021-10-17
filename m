From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] factorio: Add a '--debug' flag to update.py
Date: Sun, 17 Oct 2021 20:54:11 +0000
Message-ID: <142027.patch.879f8dc388c4@nixpkgs.nixlore.dev>
In-Reply-To: <142027@nixpkgs.nixlore.dev>
References: <142027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142027/commits/879f8dc388c434728e470634b68f1476f3fae6e8
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/update.py | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/factorio/update.py b/pkgs/games/factorio/update.py
index 3806ba3614f1..38fea8dfb4bc 100755
--- a/pkgs/games/factorio/update.py
+++ b/pkgs/games/factorio/update.py
@@ -23,6 +23,7 @@ FLAGS = flags.FLAGS
 flags.DEFINE_string('username', '', 'Factorio username for retrieving binaries.')
 flags.DEFINE_string('token', '', 'Factorio token for retrieving binaries.')
 flags.DEFINE_string('out', '', 'Output path for versions.json.')
+flags.DEFINE_boolean('debug', False, 'Produces debugging output.')
 
 
 @dataclass
@@ -158,10 +159,14 @@ def fill_in_hash(versions: OurVersionJSON) -> OurVersionJSON:
 
 
 def main(argv):
+    if FLAGS.debug:
+        logging.set_verbosity(logging.DEBUG)
+
     factorio_versions = fetch_versions()
     new_our_versions = generate_our_versions(factorio_versions)
     old_our_versions = None
     our_versions_path = find_versions_json()
+
     if our_versions_path:
         logging.info('Loading old versions.json from %s', our_versions_path)
         with open(our_versions_path, 'r') as f:
