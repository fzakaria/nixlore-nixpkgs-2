From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.consul2: init at 0.1.5
Date: Tue, 13 Sep 2022 12:59:30 +0000
Message-ID: <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
In-Reply-To: <191068@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068/commits/96480216ec4c00d0e15e849ac22011ae6afb77d3
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An extended fork of `python-consul` library which supports additional
features, for example querying services based on node metadata.

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 .../python-modules/consul2/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/consul2/default.nix

diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
new file mode 100644
index 000000000000..f381de5d59c0
--- /dev/null
+++ b/pkgs/development/python-modules/consul2/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "python-consul2";
+  version = "0.1.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-KchZ3nPhfzarmb6DH9wdkk8W6HciMyd6KO+St7mZlc0=";
+  };
+
+  propagatedBuildInputs = [
+    six
+    requests
+  ];
+
+  # Some tests require Consul binaries.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Extended Python client for Consul";
+    homepage = "https://github.com/poppyred/python-consul2";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jakubgs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf85502d987a..b8f5ee7670f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2560,6 +2560,8 @@ self: super: with self; {
 
   consul = callPackage ../development/python-modules/consul { };
 
+  consul2 = callPackage ../development/python-modules/consul2 { };
+
   container-inspector = callPackage ../development/python-modules/container-inspector { };
 
   contexter = callPackage ../development/python-modules/contexter { };
