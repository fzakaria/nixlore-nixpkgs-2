From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beetsPackages.originquery: init at 1.0.2
Date: Tue, 29 Nov 2022 01:33:31 +0000
Message-ID: <203544.patch.7665b419bfc7@nixpkgs.nixlore.dev>
In-Reply-To: <203544@nixpkgs.nixlore.dev>
References: <203544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203544/commits/7665b419bfc77eccd470ba2384b842a4660ed378
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix            |  1 +
 .../tools/audio/beets/plugins/originquery.nix | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/audio/beets/plugins/originquery.nix

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index ba468895cc41..3d96b4333007 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -94,4 +94,5 @@ lib.makeExtensible (self: {
   alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
   copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
   extrafiles = callPackage ./plugins/extrafiles.nix { beets = self.beets-minimal; };
+  originquery = callPackage ./plugins/originquery.nix { beets = self.beets-minimal; };
 })
diff --git a/pkgs/tools/audio/beets/plugins/originquery.nix b/pkgs/tools/audio/beets/plugins/originquery.nix
new file mode 100644
index 000000000000..2d777dc33464
--- /dev/null
+++ b/pkgs/tools/audio/beets/plugins/originquery.nix
@@ -0,0 +1,29 @@
+{ lib, fetchFromGitHub, beets, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "beets-originquery";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "x1ppy";
+    rev = version;
+    hash = "sha256-32S8Ik6rzw6kx69o9G/v7rVsVzGA1qv5pHegYDmTW68=";
+  };
+
+  nativeBuildInputs = [ beets ];
+
+  propagatedBuildInputs = with python3Packages; [
+    confuse
+    jsonpath_rw
+    pyyaml
+  ];
+
+  meta = with lib; {
+    description = "Integrate origin metadata (origin.txt) into beets' MusicBrainz queries";
+    homepage = "https://github.com/x1ppy/beets-originquery";
+    maintainers = with maintainers; [ somasis ];
+    license = licenses.unfree; # <https://github.com/x1ppy/beets-originquery/issues/3>
+    inherit (beets.meta) platforms;
+  };
+}
