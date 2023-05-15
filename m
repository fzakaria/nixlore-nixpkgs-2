From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.pkgs.steam: init at 1.4.3
Date: Mon, 15 May 2023 17:01:08 +0000
Message-ID: <232065.patch.3940bac37cbd@nixpkgs.nixlore.dev>
In-Reply-To: <232065@nixpkgs.nixlore.dev>
References: <232065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232065/commits/3940bac37cbd33e8bb31a33a6f4bc93b82fdafdd
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steam/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/steam/default.nix

diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
new file mode 100644
index 000000000000..443366a59810
--- /dev/null
+++ b/pkgs/development/python-modules/steam/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, six
+, pycryptodomex
+, requests
+, urllib3
+, vdf
+, gevent
+, gevent-eventemitter
+, protobuf
+, cachetools
+, types-enum34
+, cryptography
+, mock
+, pytest-vcr
+}:
+
+buildPythonPackage rec {
+  pname = "steam";
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "ValvePython";
+    repo = "steam";
+    rev = "v${version}";
+    hash = "sha256-yXujem6lpkyOAeuTGgRcRN0G8rADp+xjvP+B9dZT0bg=";
+  };
+
+  propagatedBuildInputs = [
+    six
+    pycryptodomex
+    requests
+    urllib3
+    vdf
+    gevent
+    gevent-eventemitter
+    protobuf
+    cachetools
+    types-enum34
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    pytest-vcr
+    mock
+  ];
+
+  pythonImportsCheck = [ "steam" ];
+  # doCheck = false;
+
+  meta = with lib; {
+    description = "Python package for interacting with Steam";
+    homepage = "https://github.com/ValvePython/steam";
+    license = licenses.mit;
+    # maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d026b1180c58..e8ba91f9df77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12489,6 +12489,8 @@ self: super: with self; {
 
   stdlibs = callPackage ../development/python-modules/stdlibs { };
 
+  steam = callPackage ../development/python-modules/steam { };
+
   steamodd = callPackage ../development/python-modules/steamodd { };
 
   steamship = callPackage ../development/python-modules/steamship { };
