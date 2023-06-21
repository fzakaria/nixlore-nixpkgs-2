From: "Adam Simpson" <adam@adamsimpson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llm: init at version 0.8
Date: Wed, 21 Jun 2023 20:17:34 +0000
Message-ID: <239048.patch.b626b5f78bd8@nixpkgs.nixlore.dev>
In-Reply-To: <239048@nixpkgs.nixlore.dev>
References: <239048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239048/commits/b626b5f78bd80d5bf94a708a233f1a77fcb8535b
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/llm/default.nix | 47 ++++++++++++++++++++++++++
 pkgs/applications/misc/llm/ulid.nix    | 26 ++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/misc/llm/default.nix
 create mode 100644 pkgs/applications/misc/llm/ulid.nix

diff --git a/pkgs/applications/misc/llm/default.nix b/pkgs/applications/misc/llm/default.nix
new file mode 100644
index 000000000000..7d7a4470b94c
--- /dev/null
+++ b/pkgs/applications/misc/llm/default.nix
@@ -0,0 +1,47 @@
+{ lib, python3Packages, fetchPypi, fetchFromGitHub }:
+
+let
+  sutils = python3Packages.sqlite-utils.overrideAttrs (oldAttrs: rec {
+    version = "3.35";
+    pname = "sqlite-utils";
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-j2/n+NEncs1c9FlHA6mNzQw3wP1oIN0gVBunS5/KNjo=";
+    };
+  });
+
+  ulid = import ./ulid.nix { inherit lib python3Packages fetchPypi; };
+in python3Packages.buildPythonApplication rec {
+  pname = "llm";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-jdE2P8GyvGL2u3IqdcLC5E1KgxuqTl1Zh2Mu9VCbHU0=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "click-default-group-wheel" "click-default-group"
+  '';
+
+  propagatedBuildInputs = [
+    sutils
+    ulid
+    python3Packages.click-default-group
+    python3Packages.openai
+    python3Packages.pydantic
+    python3Packages.pyyaml
+    python3Packages.pluggy
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/simonw/llm";
+    description = "Access large language models from the command-line";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ asimpson ];
+  };
+}
diff --git a/pkgs/applications/misc/llm/ulid.nix b/pkgs/applications/misc/llm/ulid.nix
new file mode 100644
index 000000000000..21d95f9f95fe
--- /dev/null
+++ b/pkgs/applications/misc/llm/ulid.nix
@@ -0,0 +1,26 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "python-ulid";
+  version = "1.1.0";
+
+  src = fetchPypi rec {
+    inherit pname version;
+    sha256 = "sha256-X7XkqR24ypPok4phM2Cz3vKZtg1B+Ecnmow5ybLpxl4=";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.setuptools
+    python3Packages.pytest
+    python3Packages.freezegun
+  ];
+
+  preBuild = ''
+        cat > setup.py << EOF
+    from setuptools import setup
+
+    if __name__ == "__main__":
+      setup()
+    EOF
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af57b4206df8..e8772b621fab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42078,4 +42078,6 @@ with pkgs;
   wpm = callPackage ../applications/misc/wpm { };
 
   yazi = callPackage ../applications/file-managers/yazi { inherit (darwin.apple_sdk.frameworks) Foundation; };
+
+  llm = callPackage ../applications/misc/llm { };
 }
