From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stt-models: init
Date: Sat, 21 May 2022 08:13:37 +0000
Message-ID: <173847.patch.ae87b79ff574@nixpkgs.nixlore.dev>
In-Reply-To: <173847@nixpkgs.nixlore.dev>
References: <173847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173847/commits/ae87b79ff574515f6db617a845b5c08fff614557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/stt/models.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/audio/stt/models.nix

diff --git a/pkgs/tools/audio/stt/models.nix b/pkgs/tools/audio/stt/models.nix
new file mode 100644
index 000000000000..ea3514cb2b98
--- /dev/null
+++ b/pkgs/tools/audio/stt/models.nix
@@ -0,0 +1,18 @@
+{
+  fetchurl,
+}:
+
+{
+  english = {
+    # https://coqui.ai/english/coqui/v0.9.3
+    scorer = fetchurl {
+      url = "https://coqui.gateway.scarf.sh/english/coqui/v0.9.3/coqui-stt-0.9.3-models.scorer";
+      sha256 = "0M+SarnKtUqKfXAAO5MbLWLr2RBe05LR7JyEACmGd5k=";
+    };
+
+    tflite = fetchurl {
+      url = "https://coqui.gateway.scarf.sh/english/coqui/v0.9.3/model.tflite";
+      sha256 = "Coj5j/Fcm/dgv32gNbna+uJA5+sACvN2+H4FKq4zEgM=";
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 743d67d5d6aa..15d8e08fc7e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32210,6 +32210,8 @@ with pkgs;
 
   stt = callPackage ../tools/audio/stt { };
 
+  stt-models = recurseIntoAttrs (callPackages ../tools/audio/stt/models.nix { });
+
   stuntrally = callPackage ../games/stuntrally {
     ogre = ogre1_9;
     mygui = mygui.override {
