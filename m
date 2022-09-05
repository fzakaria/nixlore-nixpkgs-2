From: "gp2112" <me@guip.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.telegraph: init at 2.1.0
Date: Mon, 05 Sep 2022 17:37:05 +0000
Message-ID: <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
In-Reply-To: <189887@nixpkgs.nixlore.dev>
References: <189887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189887/commits/991d1aa0a80be57b24332c58e5f596539eb63547
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/telegraph/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/telegraph/default.nix

diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
new file mode 100644
index 000000000000..a27db889c887
--- /dev/null
+++ b/pkgs/development/python-modules/telegraph/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, requests
+, httpx
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "telegraph";
+  version = "2.1.0";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    repo = "telegraph";
+    owner = "python273";
+    sha256 = "ChlQJu4kHkXUf4gOtW5HS+ThP3eQL7LsyANeS/10pLo=";
+    rev = "da629de7c00c3b8b0c7ab8ef4bf23caf419a3c6c";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests/" ];
+
+  disabledTests = [
+    "test_get_page"
+  ];
+
+  doCheck = true;
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  passthru.optional-dependencies = {
+    aio = [
+      httpx
+    ];
+  };
+
+
+  pythonImportsCheck = [ "telegraph" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/python273/telegraph";
+    description = "Telegraph API wrapper";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gp2112 ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f832b5c0c7f..e0991832eb76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10662,6 +10662,8 @@ in {
 
   telegram = callPackage ../development/python-modules/telegram { };
 
+  telegraph = callPackage ../development/python-modules/telegraph { };
+
   telethon = callPackage ../development/python-modules/telethon {
     inherit (pkgs) openssl;
   };
