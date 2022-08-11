From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.asgi-lifespan: init at 1.0.1
Date: Thu, 11 Aug 2022 10:48:53 +0000
Message-ID: <186082.patch.1fd4618e6186@nixpkgs.nixlore.dev>
In-Reply-To: <186082@nixpkgs.nixlore.dev>
References: <186082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186082/commits/1fd4618e6186ef0ec2ba641da9ec9e808bccab0c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asgi-lifespan/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/asgi-lifespan/default.nix

diff --git a/pkgs/development/python-modules/asgi-lifespan/default.nix b/pkgs/development/python-modules/asgi-lifespan/default.nix
new file mode 100644
index 000000000000..6e4fcfb26ad6
--- /dev/null
+++ b/pkgs/development/python-modules/asgi-lifespan/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, sniffio
+, pytestCheckHook
+, starlette
+, trio
+}:
+
+buildPythonPackage rec {
+  pname = "asgi-lifespan";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "florimondmanca";
+    repo = "asgi-lifespan";
+    rev = version;
+    sha256 = "sha256-QooFNxtGQYCRuITvlz3Mkd61XOwnKj6ctBzl1lJkRYE=";
+  };
+
+  postPatch = ''
+    # Remove coverage tests
+    sed -i '21,24d' setup.cfg
+  '';
+
+  propagatedBuildInputs = [
+    sniffio
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    starlette
+    trio
+  ];
+
+  pythonImportsCheck = [ "asgi_lifespan" ];
+
+  meta = with lib; {
+    description = "Programmatic startup/shutdown of ASGI apps";
+    homepage = "https://github.com/florimondmanca/asgi-lifespan";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c286acfdc9c..2e533f33a5b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -693,6 +693,8 @@ in {
 
   asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };
 
+  asgi-lifespan = callPackage ../development/python-modules/asgi-lifespan { };
+
   asgineer = callPackage ../development/python-modules/asgineer { };
 
   asgiref = callPackage ../development/python-modules/asgiref { };
