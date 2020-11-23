From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] escape provider name as well
Date: Mon, 23 Nov 2020 13:07:35 +0000
Message-ID: <104667.patch.637a57246872@nixpkgs.nixlore.dev>
In-Reply-To: <104667@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667/commits/637a57246872447d06156dd4a184366cb1a80579
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/update-provider  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index c5a1f42797e5..20cd6d1026be 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -78,15 +78,15 @@ provider_name=$(basename "$provider")
 
 # Usage: read_attr <key>
 read_attr() {
-  jq -r ".$provider_name.\"$1\"" providers.json
+  jq -r ".\"$provider_name\".\"$1\"" providers.json
 }
 
 # Usage: update_attr <key> <value>
 update_attr() {
   if [[ "$2" == "null" ]]; then
-    jq -S ".$provider_name.\"$1\" = null" providers.json | sponge providers.json
+    jq -S ".\"$provider_name\".\"$1\" = null" providers.json | sponge providers.json
   else
-    jq -S ".$provider_name.\"$1\" = \"$2\"" providers.json | sponge providers.json
+    jq -S ".\"$provider_name\".\"$1\" = \"$2\"" providers.json | sponge providers.json
   fi
 }
 
