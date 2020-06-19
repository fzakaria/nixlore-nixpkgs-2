From: "Utku Demir" <me@utdemir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] stream_layered_image: Add main method
Date: Fri, 19 Jun 2020 07:45:47 +0000
Message-ID: <91084.patch.26402290bfde@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084/commits/26402290bfdec5b012dc66c1d0418ad7ffdb284e
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../docker/stream_layered_image.py            | 127 +++++++++---------
 1 file changed, 65 insertions(+), 62 deletions(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 6687f49e1bc8..44c6cbba21c6 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -181,70 +181,73 @@ def add_bytes(tar, path, content, mtime):
     tar.addfile(ti, io.BytesIO(content))
 
 
-# Main
-
-with open(sys.argv[1], "r") as f:
-    conf = json.load(f)
-
-created = (
-  datetime.now(tz=datetime.timezone.utc)
-  if conf["created"] == "now"
-  else datetime.fromisoformat(conf["created"])
-)
-mtime = int(created.timestamp())
-
-with tarfile.open(mode="w|", fileobj=sys.stdout.buffer) as tar:
-    layers = []
-    for num, store_layer in enumerate(conf["store_layers"]):
-        print(
-          "Creating layer", num,
-          "from paths:", store_layer,
-          file=sys.stderr)
-        info = add_layer_dir(tar, store_layer, mtime=mtime)
-        layers.append(info)
-
-    print("Creating the customisation layer...", file=sys.stderr)
-    layers.append(
-      add_customisation_layer(
-        tar,
-        conf["customisation_layer"],
-        mtime=mtime
-      )
+def main():
+    with open(sys.argv[1], "r") as f:
+        conf = json.load(f)
+
+    created = (
+      datetime.now(tz=datetime.timezone.utc)
+      if conf["created"] == "now"
+      else datetime.fromisoformat(conf["created"])
     )
+    mtime = int(created.timestamp())
+
+    with tarfile.open(mode="w|", fileobj=sys.stdout.buffer) as tar:
+        layers = []
+        for num, store_layer in enumerate(conf["store_layers"]):
+            print(
+              "Creating layer", num,
+              "from paths:", store_layer,
+              file=sys.stderr)
+            info = add_layer_dir(tar, store_layer, mtime=mtime)
+            layers.append(info)
+
+        print("Creating the customisation layer...", file=sys.stderr)
+        layers.append(
+          add_customisation_layer(
+            tar,
+            conf["customisation_layer"],
+            mtime=mtime
+          )
+        )
+
+        print("Adding manifests...", file=sys.stderr)
+
+        image_json = {
+            "created": datetime.isoformat(created),
+            "architecture": conf["architecture"],
+            "os": "linux",
+            "config": conf["config"],
+            "rootfs": {
+                "diff_ids": [f"sha256:{layer.checksum}" for layer in layers],
+                "type": "layers",
+            },
+            "history": [
+                {
+                  "created": conf["created"],
+                  "comment": f"store paths: {layer.paths}"
+                }
+                for layer in layers
+            ],
+        }
+
+        image_json = json.dumps(image_json, indent=4).encode("utf-8")
+        image_json_checksum = hashlib.sha256(image_json).hexdigest()
+        image_json_path = f"{image_json_checksum}.json"
+        add_bytes(tar, image_json_path, image_json, mtime=mtime)
 
-    print("Adding manifests...", file=sys.stderr)
-
-    image_json = {
-        "created": datetime.isoformat(created),
-        "architecture": conf["architecture"],
-        "os": "linux",
-        "config": conf["config"],
-        "rootfs": {
-            "diff_ids": [f"sha256:{layer.checksum}" for layer in layers],
-            "type": "layers",
-        },
-        "history": [
+        manifest_json = [
             {
-              "created": conf["created"],
-              "comment": f"store paths: {layer.paths}"
+                "Config": image_json_path,
+                "RepoTags": [conf["repo_tag"]],
+                "Layers": [layer.path for layer in layers],
             }
-            for layer in layers
-        ],
-    }
-
-    image_json = json.dumps(image_json, indent=4).encode("utf-8")
-    image_json_checksum = hashlib.sha256(image_json).hexdigest()
-    image_json_path = f"{image_json_checksum}.json"
-    add_bytes(tar, image_json_path, image_json, mtime=mtime)
-
-    manifest_json = [
-        {
-            "Config": image_json_path,
-            "RepoTags": [conf["repo_tag"]],
-            "Layers": [layer.path for layer in layers],
-        }
-    ]
-    manifest_json = json.dumps(manifest_json, indent=4).encode("utf-8")
-    add_bytes(tar, "manifest.json", manifest_json, mtime=mtime)
+        ]
+        manifest_json = json.dumps(manifest_json, indent=4).encode("utf-8")
+        add_bytes(tar, "manifest.json", manifest_json, mtime=mtime)
+
+        print("Done.", file=sys.stderr)
+
 
-    print("Done.", file=sys.stderr)
+if __name__ == "__main__":
+    main()
