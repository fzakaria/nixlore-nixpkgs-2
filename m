From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] style(datafusion): linebreaks for *Inputs
Date: Thu, 30 Dec 2021 17:59:47 +0000
Message-ID: <152763.patch.114f62060dbf@nixpkgs.nixlore.dev>
In-Reply-To: <152763@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763/commits/114f62060dbfa69ec30e0c7f801de1c2c94cb4a4
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datafusion/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 0f54be727d8c..4b36df22d183 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -55,10 +55,18 @@ buildPythonPackage rec {
     patches = [ ./Cargo.lock.patch ];
   };
 
-  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
-  propagatedBuildInputs = [ numpy pandas pyarrow ];
+
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    pyarrow
+  ];
 
   checkInputs = [ pytest ];
   pythonImportsCheck = [ "datafusion" ];
