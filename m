From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/46] dfdatetime: init at 20230225
Date: Mon, 15 May 2023 13:30:58 +0000
Message-ID: <232046.patch.1e6a67d8ce2a@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/1e6a67d8ce2ac2bedbe9607bfc9b0e782749747e
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfdatetime/default.nix     | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfdatetime/default.nix

diff --git a/pkgs/development/python-modules/dfdatetime/default.nix b/pkgs/development/python-modules/dfdatetime/default.nix
new file mode 100644
index 000000000000..769a1a70ccf3
--- /dev/null
+++ b/pkgs/development/python-modules/dfdatetime/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "dfdatetime";
+
+  version = "20230225";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-k7Wbxeyca1r9jrNzK+q5K/EGQhG/Zgbqy/VAEYoWB+U=";
+  };
+
+  meta = with lib; {
+    description = "dfDateTime, or Digital Forensics date and time, provides date and time objects to preserve accuracy and precision";
+    downloadPage = "https://github.com/log2timeline/dfdatetime/releases";
+    homepage = "https://github.com/log2timeline/dfdatetime";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 375fce6e8eb4..fcff38b98cd5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2478,6 +2478,8 @@ self: super: with self; {
 
   devtools = callPackage ../development/python-modules/devtools { };
 
+  dfdatetime = callPackage ../development/python-modules/dfdatetime { };
+
   diagrams = callPackage ../development/python-modules/diagrams { };
 
   diceware = callPackage ../development/python-modules/diceware { };
