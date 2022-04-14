From: "Eric Wolf" <ericwolf42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minecraft-servers: init snapshot at 22w15a
Date: Thu, 14 Apr 2022 21:20:10 +0000
Message-ID: <168712.patch.11c794127a7c@nixpkgs.nixlore.dev>
In-Reply-To: <168712@nixpkgs.nixlore.dev>
References: <168712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168712/commits/11c794127a7cb2781bebf4ce31e2c4808586f721
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/update.py     | 16 ++++++++++++----
 pkgs/games/minecraft-servers/versions.json |  6 ++++++
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/minecraft-servers/update.py b/pkgs/games/minecraft-servers/update.py
index 0e7f10a8c932..841ddd1947eb 100755
--- a/pkgs/games/minecraft-servers/update.py
+++ b/pkgs/games/minecraft-servers/update.py
@@ -75,14 +75,17 @@ class Version(DataClassJsonMixin):
         return None
 
 
-def get_versions() -> List[Version]:
-    """Return a list of Version objects for all available versions."""
+def get_manifest() -> (str, List[Version]):
+    """
+    Return a tuple of the id for the latest snapshot version and a list
+    of Version objects for all available versions.
+    """
     response = requests.get(
         "https://launchermeta.mojang.com/mc/game/version_manifest.json"
     )
     response.raise_for_status()
     data = response.json()
-    return [Version.from_dict(version) for version in data["versions"]]
+    return (data["latest"]["snapshot"], [Version.from_dict(version) for version in data["versions"]])
 
 
 def get_major_release(version_id: str) -> str:
@@ -127,12 +130,17 @@ def generate() -> Dict[str, Dict[str, str]]:
     Return a dictionary containing the latest url, sha1 and version for each major
     release.
     """
-    versions = get_versions()
+    (latest_snapshot, versions) = get_manifest()
     releases = list(
         filter(lambda version: version.type == "release", versions)
     )  # remove snapshots and betas
     latest_major_releases = get_latest_major_releases(releases)
 
+    [latest_snapshot_version] = list(
+        filter(lambda version: version.id == latest_snapshot, versions)
+    )
+    latest_major_releases['snapshot'] = latest_snapshot_version
+
     servers = {
         version: Download.schema().dump(download_info)  # Download -> dict
         for version, download_info in {
diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
index ba0b652a6bdc..3d64047fdce6 100644
--- a/pkgs/games/minecraft-servers/versions.json
+++ b/pkgs/games/minecraft-servers/versions.json
@@ -100,5 +100,11 @@
     "sha1": "d8321edc9470e56b8ad5c67bbd16beba25843336",
     "version": "1.2.5",
     "javaVersion": null
+  },
+  "snapshot": {
+    "url": "https://launcher.mojang.com/v1/objects/2760f745a00711bcc19bf78d6056019f69318d03/server.jar",
+    "sha1": "2760f745a00711bcc19bf78d6056019f69318d03",
+    "version": "22w15a",
+    "javaVersion": 17
   }
 }
