From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spotdl: 4.0.7 -> 4.1.3
Date: Wed, 05 Apr 2023 13:38:42 +0000
Message-ID: <224821.patch.27058442a488@nixpkgs.nixlore.dev>
In-Reply-To: <224821@nixpkgs.nixlore.dev>
References: <224821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224821/commits/27058442a4880fe5398276de476a2e7d1a5de96c
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...h.py-lazily-initalize-YTMusic-client.patch | 55 +++++++++++++++++++
 pkgs/tools/audio/spotdl/default.nix           | 13 ++++-
 2 files changed, 66 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/audio/spotdl/0001-utils-search.py-lazily-initalize-YTMusic-client.patch

diff --git a/pkgs/tools/audio/spotdl/0001-utils-search.py-lazily-initalize-YTMusic-client.patch b/pkgs/tools/audio/spotdl/0001-utils-search.py-lazily-initalize-YTMusic-client.patch
new file mode 100644
index 000000000000..56704d577c36
--- /dev/null
+++ b/pkgs/tools/audio/spotdl/0001-utils-search.py-lazily-initalize-YTMusic-client.patch
@@ -0,0 +1,55 @@
+From c83aa3c01d29561605e0b41c9924dfee4f909ec4 Mon Sep 17 00:00:00 2001
+From: ckie <git-525ff67@ckie.dev>
+Date: Wed, 5 Apr 2023 16:16:44 +0300
+Subject: [PATCH] utils/search.py: lazily initalize YTMusic() client
+
+---
+ spotdl/utils/search.py | 15 +++++++++++----
+ 1 file changed, 11 insertions(+), 4 deletions(-)
+
+diff --git a/spotdl/utils/search.py b/spotdl/utils/search.py
+index ec8c158..df0adc0 100644
+--- a/spotdl/utils/search.py
++++ b/spotdl/utils/search.py
+@@ -33,7 +33,14 @@
+ ]
+ 
+ logger = logging.getLogger(__name__)
+-client = YTMusic()
++
++client = None
++def get_ytm_client() -> YTMusic:
++    if client is None:
++        client = YTMusic()
++    # type: ignore
++    return client
++
+ 
+ 
+ class QueryError(Exception):
+@@ -356,11 +363,11 @@ def create_ytm_album(url: str, fetch_songs: bool = True) -> Album:
+     if "?list=" not in url or not url.startswith("https://music.youtube.com/"):
+         raise ValueError(f"Invalid album url: {url}")
+ 
+-    browse_id = client.get_album_browse_id(url.split("?list=")[1].split("&")[0])
++    browse_id = get_ytm_client().get_album_browse_id(url.split("?list=")[1].split("&")[0])
+     if browse_id is None:
+         raise ValueError(f"Invalid album url: {url}")
+ 
+-    album = client.get_album(browse_id)
++    album = get_ytm_client().get_album(browse_id)
+ 
+     if album is None:
+         raise ValueError(f"Couldn't fetch album: {url}")
+@@ -412,7 +419,7 @@ def create_ytm_playlist(url: str, fetch_songs: bool = True) -> Playlist:
+         playlist_id = url.split("/browse/")[1]
+     else:
+         playlist_id = url.split("?list=")[1]
+-    playlist = client.get_playlist(playlist_id, None)  # type: ignore
++    playlist = get_ytm_client().get_playlist(playlist_id, None)  # type: ignore
+ 
+     if playlist is None:
+         raise ValueError(f"Couldn't fetch playlist: {url}")
+-- 
+2.39.2
+
diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
index e8ceaee81925..143562030f9d 100644
--- a/pkgs/tools/audio/spotdl/default.nix
+++ b/pkgs/tools/audio/spotdl/default.nix
@@ -6,7 +6,10 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "spotdl";
-  version = "4.0.7";
+  # The websites spotdl (sometimes indirectly) deals with are a moving target.
+  # That means that downloads do occasionally break. Because of that, updates
+  # should always be backported to the latest stable release.
+  version = "4.1.3";
 
   format = "pyproject";
 
@@ -14,9 +17,15 @@ python3.pkgs.buildPythonApplication rec {
     owner = "spotDL";
     repo = "spotify-downloader";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+hkdrPi3INs16SeAl+iXOE9KFDzG/TYXB3CDd8Tigwk=";
+    hash = "sha256-XsOecKwSgLWasZw3A4LKSSwEfq93oQM9IrsAIR2M28o=";
   };
 
+  patches = [
+    # fix redundant unconditional network access for all tests
+    # see spotdl issue #1789 -- should be included in next (or 2nd next?) release
+    ./0001-utils-search.py-lazily-initalize-YTMusic-client.patch
+  ];
+
   nativeBuildInputs = with python3.pkgs; [
     poetry-core
     pythonRelaxDepsHook
