From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.rsyscall: init at 0.0.3
Date: Sat, 13 Nov 2021 22:35:43 +0000
Message-ID: <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
In-Reply-To: <145809@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809/commits/14621240e6caa2b14983159158bc7f1fa1632e6e
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rsyscall/default.nix       | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/rsyscall/default.nix

diff --git a/pkgs/development/python-modules/rsyscall/default.nix b/pkgs/development/python-modules/rsyscall/default.nix
new file mode 100644
index 000000000000..787bd606b9a1
--- /dev/null
+++ b/pkgs/development/python-modules/rsyscall/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, buildPythonPackage
+, cffi
+, trio
+, typeguard
+, pyroute2
+, outcome
+, nixdeps
+, pytestCheckHook
+, typing-extensions
+, pythonOlder
+, fetchPypi
+, librsyscall
+, nix
+, socat
+, pkg-config
+, openssh
+, coreutils
+}:
+
+buildPythonPackage rec {
+  pname = "rsyscall";
+  version = "0.0.3";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wvviglibnkkh332f27hqzjyz7ipbp6h3p845h0x77y1vlsf4gxk";
+  };
+
+  buildInputs = [
+    cffi
+    librsyscall
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    trio
+    typeguard
+    pyroute2
+    outcome
+    nixdeps
+  ];
+  # rsyscall uses these to build containers on the fly
+  exportReferencesGraph = [
+    "nix" nix
+    "librsyscall" librsyscall
+    "openssh" openssh
+    "coreutils" coreutils
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    typing-extensions
+    socat
+  ];
+  disabledTests = [
+    "ssh"    # the build user's login shell is /noshell
+    "net"    # /dev/net/tun doesn't exist
+    "nix"    # can't use Nix in the build sandbox
+    "pgid"   # /proc/sys/kernel/ns_last_pid doesn't exist
+    "fuse"   # /dev/fuse doesn't exist
+  ];
+  # pytestCheckHook runs against the source tree rather than the installed version by default,
+  # but we need to test against the installed version because there's a compiled extension.
+  preCheck = "cd $out";
+
+  meta = with lib; {
+    description = "A library for making system calls remotely, through another process";
+    homepage = "https://github.com/catern/rsyscall";
+    license = licenses.mit;
+    maintainers = with maintainers; [ catern ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a082328164a0..1ac7468b41df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8258,6 +8258,8 @@ in {
 
   rstcheck = callPackage ../development/python-modules/rstcheck { };
 
+  rsyscall = callPackage ../development/python-modules/rsyscall { };
+
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
 
   rtoml = callPackage ../development/python-modules/rtoml { };
