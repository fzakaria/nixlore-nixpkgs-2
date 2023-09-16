From: "Utku Demir" <me@utdemir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Doc updates
Date: Sat, 16 Sep 2023 00:44:43 +0000
Message-ID: <255396.patch.705382450013@nixpkgs.nixlore.dev>
In-Reply-To: <255396@nixpkgs.nixlore.dev>
References: <255396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255396/commits/705382450013a8da38af9ac8bbc1beb3e1b06007
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/dockertools.section.md        | 8 +++++++-
 pkgs/build-support/docker/stream_layered_image.py | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 3ac4f224b5de..99e014d90039 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -151,10 +151,16 @@ Create a Docker image with many of the store paths being on their own layer to i
 
 `created` _optional_
 
-: Date and time the layers were created. Follows the same `now` exception supported by `buildImage`.
+: Date and time the docker image is created. Follows the same `now` exception supported by `buildImage`.
 
     *Default:* `1970-01-01T00:00:01Z`
 
+`mtime` _optional_
+
+: Date and time set as the modification time of the files in the layers. Defaults to the value of `created`.
+
+    *Default:* `null`
+
 `maxLayers` _optional_
 
 : Maximum number of layers to create.
diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 2d0ff1762a79..0ca644ce10a5 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -326,7 +326,7 @@ def main():
     )
 
     mtime = (
-        datetime.fromisoformat(conf["mtime"]) 
+        datetime.fromisoformat(conf["mtime"])
             if conf.get("mtime") # if mtime is specified and not falsey
             else created
     )
