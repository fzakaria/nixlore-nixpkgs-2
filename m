From: "Utku Demir" <me@utdemir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add 'mtime' argument to streamLayeredImage so 'created' can be set without invalidating the layers
Date: Sat, 16 Sep 2023 00:44:42 +0000
Message-ID: <255396.patch.34e391a8241d@nixpkgs.nixlore.dev>
In-Reply-To: <255396@nixpkgs.nixlore.dev>
References: <255396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255396/commits/34e391a8241d46e648eee15382b18df0949f589c
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix             |  8 ++++++--
 pkgs/build-support/docker/stream_layered_image.py | 12 ++++++++++--
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1ac0a69f7451..d8a57b838278 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -856,6 +856,9 @@ rec {
     , # Time of creation of the image. Passing "now" will make the
       # created date be the time of building.
       created ? "1970-01-01T00:00:01Z"
+    , # mtime to set on the files in the image. When not set, 'created' field will be used
+      # instead.
+      mtime ? null
     , # Optional bash script to run on the files prior to fixturizing the layer.
       extraCommands ? ""
     , # Optional bash script to run inside fakeroot environment.
@@ -942,7 +945,7 @@ rec {
 
         conf = runCommand "${baseName}-conf.json"
           {
-            inherit fromImage maxLayers created;
+            inherit fromImage maxLayers created mtime;
             imageName = lib.toLower name;
             preferLocalBuild = true;
             passthru.imageTag =
@@ -1021,7 +1024,8 @@ rec {
               "store_layers": $store_layers[0],
               "customisation_layer", $customisation_layer,
               "repo_tag": $repo_tag,
-              "created": $created
+              "created": $created,
+              "mtime": $mtime
             }
             ' --arg store_dir "${storeDir}" \
               --argjson from_image ${if fromImage == null then "null" else "'\"${fromImage}\"'"} \
diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index d7c63eb43a78..2d0ff1762a79 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -8,7 +8,8 @@ image as an uncompressed tarball to stdout:
 * "architecture", "config", "os", "created", "repo_tag" correspond to
   the fields with the same name on the image spec [2].
 * "created" can be "now".
-* "created" is also used as mtime for files added to the image.
+* "mtime" is mtime for files added to the image. It defaults to "created"
+  if not specified.
 * "store_layers" is a list of layers in ascending order, where each
   layer is the list of store paths to include in that layer.
 
@@ -323,7 +324,14 @@ def main():
       if conf["created"] == "now"
       else datetime.fromisoformat(conf["created"])
     )
-    mtime = int(created.timestamp())
+
+    mtime = (
+        datetime.fromisoformat(conf["mtime"]) 
+            if conf.get("mtime") # if mtime is specified and not falsey
+            else created
+    )
+    mtime = int(mtime.timestamp())
+
     store_dir = conf["store_dir"]
 
     from_image = load_from_image(conf["from_image"])
