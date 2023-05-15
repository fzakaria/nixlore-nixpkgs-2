From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/46] artifacts: init at 20221219
Date: Mon, 15 May 2023 13:30:57 +0000
Message-ID: <232046.patch.6cc13785f1ad@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/6cc13785f1add402237dcad5bce8068e0c82c23f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/artifacts/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/artifacts/default.nix

diff --git a/pkgs/development/python-modules/artifacts/default.nix b/pkgs/development/python-modules/artifacts/default.nix
new file mode 100644
index 000000000000..0b3282aec823
--- /dev/null
+++ b/pkgs/development/python-modules/artifacts/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, pyyaml }:
+
+buildPythonPackage rec {
+  pname = "artifacts";
+
+  version = "20221219";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-rCmmzA9OmUiJPVrOJu2N61zj6Z4MysJP6fOTKRibCm0=";
+  };
+
+  propagatedBuildInputs = [ pyyaml ];
+
+  meta = with lib; {
+    description = "A free, community-sourced, machine-readable knowledge base of forensic artifacts that the world can use both as an information source and within other tools";
+    downloadPage = "https://github.com/ForensicArtifacts/artifacts/releases";
+    homepage = "https://github.com/ForensicArtifacts/artifacts";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a206aa5323cb..375fce6e8eb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -632,6 +632,8 @@ self: super: with self; {
 
   arsenic = callPackage ../development/python-modules/arsenic { };
 
+  artifacts = callPackage ../development/python-modules/artifacts { };
+
   arviz = callPackage ../development/python-modules/arviz { };
 
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
