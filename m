From: "Mukund Lakshman" <yaymukund@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: Pin autoconf to 0.31
Date: Sun, 25 Jul 2021 13:14:28 +0000
Message-ID: <131474.patch.2fc9bbc44e0d@nixpkgs.nixlore.dev>
In-Reply-To: <131474@nixpkgs.nixlore.dev>
References: <131474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131474/commits/2fc9bbc44e0d7fe5681b4e4c48f4b3dcba889676
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents https://bugs.launchpad.net/calibre/+bug/1936889 which has
been patched [1] in calibre master but not yet released.

[1]: https://github.com/kovidgoyal/calibre/commit/4f9e83e6426483b6cc0929c61f9207c33c573fec
---
 pkgs/applications/misc/calibre/default.nix  |  2 +-
 pkgs/applications/misc/calibre/zeroconf.nix | 47 +++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/calibre/zeroconf.nix

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index d27c9c9af653..c84f7847a342 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -94,7 +94,7 @@ mkDerivation rec {
       python
       regex
       sip
-      zeroconf
+      (callPackage ./zeroconf.nix { })
       # the following are distributed with calibre, but we use upstream instead
       odfpy
     ] ++ lib.optional (unrarSupport) unrardll
diff --git a/pkgs/applications/misc/calibre/zeroconf.nix b/pkgs/applications/misc/calibre/zeroconf.nix
new file mode 100644
index 000000000000..9f176bb18b4b
--- /dev/null
+++ b/pkgs/applications/misc/calibre/zeroconf.nix
@@ -0,0 +1,47 @@
+{ stdenv
+, lib
+, buildPythonPackage
+, fetchPypi
+, ifaddr
+, pythonOlder
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "zeroconf";
+  version = "0.31.0";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-U6GAJIRxxvgb0f/8vOA+2T19jq8QkFyRIaweqZbRmEQ=";
+  };
+
+  propagatedBuildInputs = [ ifaddr ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "zeroconf/test.py" ];
+
+  disabledTests = [
+    # disable tests that expect some sort of networking in the build container
+    "test_close_multiple_times"
+    "test_launch_and_close"
+    "test_launch_and_close_v4_v6"
+    "test_launch_and_close_v6_only"
+    "test_integration_with_listener_ipv6"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "test_lots_of_names"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "zeroconf" ];
+
+  meta = with lib; {
+    description = "Python implementation of multicast DNS service discovery";
+    homepage = "https://github.com/jstasiak/python-zeroconf";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ ];
+  };
+}
