From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.camply: init at 0.22.1
Date: Sun, 31 Jul 2022 19:28:18 +0000
Message-ID: <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
In-Reply-To: <184315@nixpkgs.nixlore.dev>
References: <184315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184315/commits/93eb7afba7eb5f29f561570d769609fc4d2fa30f
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/camply/default.nix         | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/camply/default.nix

diff --git a/pkgs/development/python-modules/camply/default.nix b/pkgs/development/python-modules/camply/default.nix
new file mode 100644
index 000000000000..6f56ad24b7d5
--- /dev/null
+++ b/pkgs/development/python-modules/camply/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, click
+, fake-useragent
+, hatchling
+, pandas
+, pydantic
+, python-dotenv
+, pytz
+, pyyaml
+, ratelimit
+, requests
+, rich
+, rich-click
+, tenacity
+}:
+
+buildPythonPackage rec {
+  pname = "camply";
+  version = "0.22.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9FW4qdsrpXw9JbZCVB1CyOgvFViFlEBn8sEXiKKuzw4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'requests~=2.28.2' 'requests~=2.31.0'
+  '';
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    click
+    fake-useragent
+    pandas
+    pydantic
+    python-dotenv
+    pytz
+    pyyaml
+    ratelimit
+    requests
+    rich
+    rich-click
+    tenacity
+  ];
+
+  pythonImportsCheckHook = [ "camply" ];
+
+  meta = with lib; {
+    description = "Tool to find campsites at sold out campgrounds";
+    homepage = "https://github.com/juftin/camply";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ willcohen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a8dd7112725..9a7a1c0fb92f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1617,6 +1617,8 @@ self: super: with self; {
 
   camel-converter = callPackage ../development/python-modules/camel-converter { };
 
+  camply = callPackage ../development/python-modules/camply { };
+
   can = callPackage ../development/python-modules/can { };
 
   canmatrix = callPackage ../development/python-modules/canmatrix { };
