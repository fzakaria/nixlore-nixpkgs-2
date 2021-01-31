From: "Fritz Otlinghaus" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/venus: add feed types
Date: Sun, 31 Jan 2021 11:26:59 +0000
Message-ID: <111440.patch.a714e6d59fbf@nixpkgs.nixlore.dev>
In-Reply-To: <111440@nixpkgs.nixlore.dev>
References: <111440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111440/commits/a714e6d59fbf2189d407615a755acff7f6e18662
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/venus.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/programs/venus.nix b/nixos/modules/programs/venus.nix
index 58faf38777d0..bcf401f54b82 100644
--- a/nixos/modules/programs/venus.nix
+++ b/nixos/modules/programs/venus.nix
@@ -133,6 +133,21 @@ in
 
       feeds = mkOption {
         default = [];
+        type = types.listOf (types.submodule { options = {
+            feedUrl = mkOption {
+              type = types.str;
+              description = "Url for feed.";
+            };
+            name = mkOption {
+              type = types.str;
+              description = "Name of feed.";
+            };
+            homepageUrl = mkOption {
+              type = types.str;
+              description = "Feed Homepage url.";
+            };
+          };
+        });
         example = [
           {
             name = "Rok Garbas";
