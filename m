From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linkedin-messaging: init at v0.5.0
Date: Thu, 19 Aug 2021 15:18:44 +0000
Message-ID: <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
In-Reply-To: <134816@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816/commits/0bf9f386055b72504d660edb6366482475087753
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linkedin-messaging/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/linkedin-messaging/default.nix

diff --git a/pkgs/development/python-modules/linkedin-messaging/default.nix b/pkgs/development/python-modules/linkedin-messaging/default.nix
new file mode 100644
index 000000000000..f17dfe43106a
--- /dev/null
+++ b/pkgs/development/python-modules/linkedin-messaging/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry
+, aiohttp
+, beautifulsoup4
+, dataclasses-json
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "linkedin-messaging";
+  version = "0.5.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "sumnerevans";
+    repo = "linkedin-messaging-api";
+    rev = "v${version}";
+    sha256 = "sha256-Jjhaua9zUDX+dMaaFNKVf2cojRIfiVjHZvNlmJHw8rc=";
+  };
+
+  nativeBuildInputs = [
+    poetry
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+    beautifulsoup4
+    dataclasses-json
+  ];
+
+  postPatch = ''
+    sed -i "/--cov/d" pyproject.toml
+  '';
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "linkedin_messaging" ];
+
+  meta = with lib; {
+    description = "An unofficial API for interacting with LinkedIn Messaging.";
+    homepage = "https://github.com/sumnerevans/linkedin-messaging-api";
+    license = licenses.asl20;
+    maintainers = [ maintainers.sumnerevans ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 686dd8c0f363..44e44a5c22c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4295,6 +4295,8 @@ in {
 
   line_profiler = callPackage ../development/python-modules/line_profiler { };
 
+  linkedin-messaging = callPackage ../development/python-modules/linkedin-messaging { };
+
   linkify-it-py = callPackage ../development/python-modules/linkify-it-py { };
 
   linode-api = callPackage ../development/python-modules/linode-api { };
