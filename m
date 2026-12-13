From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/66] python3Packages.google-cloud-aiplatform: disable test_admit on darwin
Date: Sun, 13 Dec 2026 20:13:03 +0000
Message-ID: <601992.patch.3484b54c610a@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/3484b54c610a8791ac9d8c086ecb3e51dce3fe52
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-aiplatform/default.nix       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
index 7a5e5fe9d069..bf0c19c716b6 100644
--- a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   aiohttp,
   buildPythonPackage,
   cloudpickle,
@@ -165,6 +166,10 @@ buildPythonPackage (finalAttrs: {
     # PIL (Pillow) not available as a check dep
     "test_partstype_prompt_constructor"
     "test_partstype_prompt_assemble_contents"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Real-time sleep granularity makes the timing assertion fail
+    "test_admit"
   ];
 
   pythonImportsCheck = [ "google.cloud.aiplatform" ];
