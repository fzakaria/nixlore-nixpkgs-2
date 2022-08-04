From: "Wesley Nelson" <wgn@wesnel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.roundrobin: init at 0.0.4
Date: Thu, 04 Aug 2022 01:31:22 +0000
Message-ID: <185087.patch.e5c9af7d1164@nixpkgs.nixlore.dev>
In-Reply-To: <185087@nixpkgs.nixlore.dev>
References: <185087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185087/commits/e5c9af7d11649198b97143feac4f241a43af4c2b
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roundrobin/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/roundrobin/default.nix

diff --git a/pkgs/development/python-modules/roundrobin/default.nix b/pkgs/development/python-modules/roundrobin/default.nix
new file mode 100644
index 000000000000..9cc92b70ec60
--- /dev/null
+++ b/pkgs/development/python-modules/roundrobin/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "roundrobin";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "linnik";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-eedE4PE43sbJE/Ktrc31KjVdfqe2ChKCYUNIl7fir0E=";
+  };
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} -m unittest discover
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ pname ];
+
+  meta = with lib; {
+    homepage = "https://github.com/linnik/roundrobin";
+    description = "Collection of roundrobin utilities";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wesnel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5b65cc2e962..03757fe0338c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9607,6 +9607,8 @@ in {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  roundrobin = callPackage ../development/python-modules/roundrobin { };
+
   routes = callPackage ../development/python-modules/routes { };
 
   rova = callPackage ../development/python-modules/rova { };
