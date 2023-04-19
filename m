From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmlunittest: init at 0.5.0
Date: Wed, 19 Apr 2023 07:06:50 +0000
Message-ID: <227011.patch.1a2e3ffd7bf2@nixpkgs.nixlore.dev>
In-Reply-To: <227011@nixpkgs.nixlore.dev>
References: <227011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227011/commits/1a2e3ffd7bf23654c00e9acfc14422bbf26d03e5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmlunittest/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/xmlunittest/default.nix

diff --git a/pkgs/development/python-modules/xmlunittest/default.nix b/pkgs/development/python-modules/xmlunittest/default.nix
new file mode 100644
index 000000000000..3c1c695b97b5
--- /dev/null
+++ b/pkgs/development/python-modules/xmlunittest/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, lxml
+}:
+
+buildPythonPackage rec {
+  pname = "xmlunittest";
+  version = "0.5.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Exirel";
+    repo = "python-xmlunittest";
+    rev = version;
+    hash = "sha256-aTLtzYlIX9wroMQN64V6S1sNeo8ZvkKX5r8b46xjN/U=";
+  };
+
+  propagatedBuildInputs = [
+    lxml
+  ];
+
+  meta = with lib; {
+    description = "Library using lxml and unittest for unit testing XML";
+    homepage = "https://github.com/Exirel/python-xmlunittest";
+    changelog = "https://github.com/Exirel/python-xmlunittest/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a63f8797aacc..d16039520f83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12830,6 +12830,8 @@ self: super: with self; {
 
   xmltodict = callPackage ../development/python-modules/xmltodict { };
 
+  xmlunittest = callPackage ../development/python-modules/xmlunittest { };
+
   xml-marshaller = callPackage ../development/python-modules/xml-marshaller { };
 
   xmodem = callPackage ../development/python-modules/xmodem { };
