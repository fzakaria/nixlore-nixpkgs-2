From: "Elliott Villars" <elliottvillars@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.8-hdlparse: init at 1.0.4
Date: Sat, 08 Aug 2020 19:31:48 +0000
Message-ID: <94961.patch.df9a62f3dde4@nixpkgs.nixlore.dev>
In-Reply-To: <94961@nixpkgs.nixlore.dev>
References: <94961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94961/commits/df9a62f3dde4259b9dc5a6d71da7dea693379346
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Elliott Villars <elliottvillars@gmail.com>
---
 .../python-modules/hdlparse/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/hdlparse/default.nix

diff --git a/pkgs/development/python-modules/hdlparse/default.nix b/pkgs/development/python-modules/hdlparse/default.nix
new file mode 100644
index 000000000000..d56558181229
--- /dev/null
+++ b/pkgs/development/python-modules/hdlparse/default.nix
@@ -0,0 +1,22 @@
+{stdenv,buildPythonPackage, fetchPypi}:
+
+buildPythonPackage rec {
+	pname = "hdlparse";
+	version = "1.0.4";
+	src = fetchPypi {
+		inherit pname version;
+		sha256 = "fb6230ed1e7a04a8f82f8d3fb59791d0751ae35e5b8e58dbbf2cbcf100d0d0f2";
+	};
+
+#This module does not contain any tests.
+	doCheck = false;
+	meta = with stdenv.lib; {
+		homepage = https://kevinpt.github.io/hdlparse/;
+		description = "Hdlparse is a simple package implementing a rudimentary parser for VHDL and Verilog.";
+		license = licenses.mit;
+		maintainers = with maintainers; [
+			Necryotiks
+		];
+	};
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8e100883cbd..ac0fd5c7ac34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -858,6 +858,8 @@ in {
 
   hdmedians = callPackage ../development/python-modules/hdmedians { };
 
+  hdlparse = callPackage ../development/python-modules/hdlparse { };
+
   hiyapyco = callPackage ../development/python-modules/hiyapyco { };
 
   hocr-tools = callPackage ../development/python-modules/hocr-tools { };
