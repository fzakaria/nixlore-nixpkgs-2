From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3.pkgs.requests-futures: init at v4.0.0.dev8+402.g9f1027f
Date: Sat, 17 Apr 2021 12:17:02 +0000
Message-ID: <119702.patch.b846d83ec2c6@nixpkgs.nixlore.dev>
In-Reply-To: <119702@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702/commits/b846d83ec2c6409e80d9aefcbea450a92a6b09f0
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-futures/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-futures/default.nix

diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
new file mode 100644
index 000000000000..93f7710563a5
--- /dev/null
+++ b/pkgs/development/python-modules/requests-futures/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, requests
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "requests-futures";
+  version = "0.9.9-27-gf126048";
+  disabled = pythonOlder "3.3";
+
+  src = fetchFromGitHub {
+    owner = "ross";
+    repo = "requests-futures";
+    rev = "f12604869b80c730192a84403f8a9b513c3f2520";
+    sha256 = "0a2n4gxpv7wlp7wxjppnigbwvc36zjam97xdzk1g8xg43jb6pjhd";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  # tests try to access network
+  doCheck = false;
+
+  pythonImportsCheck = [ "requests_futures" ];
+
+  meta = with lib; {
+    description = "Asynchronous Python HTTP Requests for Humans using Futures";
+    homepage = "https://github.com/ross/requests-futures";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ evils ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22df1c35d93..09b2f067308f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7354,6 +7354,8 @@ in {
 
   requests-cache = callPackage ../development/python-modules/requests-cache { };
 
+  requests-futures = callPackage ../development/python-modules/requests-futures { };
+
   requests-hawk = callPackage ../development/python-modules/requests-hawk { };
 
   requests = callPackage ../development/python-modules/requests { };
