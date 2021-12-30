From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chore(datafusion): pass pyargs to pytest
Date: Thu, 30 Dec 2021 17:59:44 +0000
Message-ID: <152763.patch.0959e613087c@nixpkgs.nixlore.dev>
In-Reply-To: <152763@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763/commits/0959e613087c9895e620280d1d21a1ae7808b1f6
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix      |  6 ++++++
 .../development/python-modules/datafusion/default.nix | 11 +++++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 031b4fc46cc1..1963b82e11a8 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -207,6 +207,12 @@ stdenv.mkDerivation rec {
       ];
     in
     lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";
+
+  preInstallCheck = ''
+    export HOME
+    HOME="$(mktemp -d)"
+  '';
+
   installCheckInputs = [ perl which ] ++ lib.optional enableS3 minio;
   installCheckPhase =
     let
diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index dc6815ba1195..7f9e4bba86ad 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -11,10 +11,10 @@
 , numpy
 , pandas
 , pyarrow
+, pytest
 }:
 
 let
-
   # le sigh, the perils of unrelated versions of software living in the
   # same repo: there's no obvious way to map the top level source repo
   # (arrow-datafusion) version to the version of contained repo
@@ -60,7 +60,14 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
   propagatedBuildInputs = [ numpy pandas pyarrow ];
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [ pytest ];
+  pythonImportsCheck = [ "datafusion" ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest --pyargs "${pname}"
+    runHook postCheck
+  '';
 
   meta = with lib; {
     description = "Extensible query execution framework";
