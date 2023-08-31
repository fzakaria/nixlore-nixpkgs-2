From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.{google-cloud-bigquery,insightface,worldengine}: mark as broken
Date: Thu, 31 Aug 2023 19:24:25 +0000
Message-ID: <252624.patch.11c98fd1ec1d@nixpkgs.nixlore.dev>
In-Reply-To: <252624@nixpkgs.nixlore.dev>
References: <252624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252624/commits/11c98fd1ec1d6fe769467754097fbc5e76f448d5
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigquery/default.nix           | 2 ++
 pkgs/development/python-modules/insightface/default.nix        | 3 +++
 pkgs/development/python-modules/worldengine/default.nix        | 1 +
 3 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
index 69a32d87a1f5e..7edbedb80c6a3 100644
--- a/pkgs/development/python-modules/google-cloud-bigquery/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
@@ -127,6 +127,8 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    # Not compatible with pyarrow13 yet.
+    broken = true;
     description = "Google BigQuery API client library";
     homepage = "https://github.com/googleapis/python-bigquery";
     changelog = "https://github.com/googleapis/python-bigquery/blob/v${version}/CHANGELOG.md";
diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 6d5c4a66239cc..e06b86f918021 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -69,6 +69,9 @@ buildPythonPackage rec {
   doCheck = false; # Upstream has no tests
 
   meta = with lib; {
+    # Both protobuf3 and protobuf4 in the build closure.
+    # related: https://github.com/onnx/onnx/issues/5563
+    broken = true;
     description = "State-of-the-art 2D and 3D Face Analysis Project";
     homepage = "https://github.com/deepinsight/insightface";
     license = licenses.mit;
diff --git a/pkgs/development/python-modules/worldengine/default.nix b/pkgs/development/python-modules/worldengine/default.nix
index 32c69b0012494..28d25317afa91 100644
--- a/pkgs/development/python-modules/worldengine/default.nix
+++ b/pkgs/development/python-modules/worldengine/default.nix
@@ -68,6 +68,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    broken = true;
     homepage = "https://github.com/mindwerks/worldengine";
     description = "World generator using simulation of plates, rain shadow, erosion, etc";
     license = licenses.mit;
