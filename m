From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-support.docker: fromImage will now actually use the config from the base image
Date: Sat, 06 Feb 2021 08:24:50 +0000
Message-ID: <112105.patch.f0f520904864@nixpkgs.nixlore.dev>
In-Reply-To: <112105@nixpkgs.nixlore.dev>
References: <112105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112105/commits/f0f520904864f8f54270c372eba9cdb774a79645
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 0c9d4f110ada..902ed404bd16 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -556,7 +556,7 @@ rec {
 
         mkdir image
         touch baseFiles
-        baseEnvs='[]'
+        baseVars='{}'
         if [[ -n "$fromImage" ]]; then
           echo "Unpacking base image..."
           tar -C image -xpf "$fromImage"
@@ -564,7 +564,7 @@ rec {
           # Store the layers and the environment variables from the base image
           cat ./image/manifest.json  | jq -r '.[0].Layers | .[]' > layer-list
           configName="$(cat ./image/manifest.json | jq -r '.[0].Config')"
-          baseEnvs="$(cat "./image/$configName" | jq '.config.Env // []')"
+          baseVars="$(cat "./image/$configName" | jq '.config | {Hostname, User, ExposedPorts, Env, Cmd, Volumes, WorkingDir, Entrypoint, Labels, Shell, Healthcheck} | with_entries(select(.value != null))')"
 
           # Extract the parentID from the manifest
           if [[ -n "$fromImageName" ]] && [[ -n "$fromImageTag" ]]; then
@@ -647,8 +647,27 @@ rec {
           echo "$layerID/layer.tar"
         ) | sponge layer-list
 
-        # Create image json and image manifest
-        imageJson=$(cat ${baseJson} | jq '.config.Env = $baseenv + .config.Env' --argjson baseenv "$baseEnvs")
+        # Create env json, image json and image manifest
+        envJson=$(jq -s '
+# this will essantially split up the list seperated by `=`,
+# so that we get a key value list, which we convert into
+# a object of { key = value }; which we use to find duplicates
+# later on. Keep in mind that we do support `KEY`, as suppose to
+# `KEY=VALUE`, we will still add the `=` to a plain (`KEY` -> `KEY=`).
+# this should be fixed at some point (TODO/BUG as this sets the value,
+# to empty as opposed to doing nothing).
+def envListToDict: (
+    map(match("([^=]+)=?(.*)?")
+    | {(.captures[0].string): .captures[1].string})
+    | if (. | length) > 0 then . | add else {} end
+);
+
+($basevars.Env // [] | envListToDict) * (.[0].config.Env // [] | envListToDict)
+| to_entries | map(.key+"="+(.value))
+' --argjson basevars "$baseVars" ${baseJson})
+
+        imageJson=$(cat ${baseJson} | jq '.config = ($basevars * (.config // {}))' --argjson basevars "$baseVars")
+        imageJson=$(echo "$imageJson" | jq '.config.Env = $newenv' --argjson newenv "$envJson")
         imageJson=$(echo "$imageJson" | jq ". + {\"rootfs\": {\"diff_ids\": [], \"type\": \"layers\"}}")
         manifestJson=$(jq -n "[{\"RepoTags\":[\"$imageName:$imageTag\"]}]")
 
