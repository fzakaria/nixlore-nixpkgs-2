From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] protonvpn-nm-lib: init at 3.3.2
Date: Mon, 05 Jul 2021 15:45:15 +0000
Message-ID: <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
In-Reply-To: <129333@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333/commits/7a55069def00350c8654665ece3271e9a722da12
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../protonvpn-nm-lib/binary-paths.patch       | 25 +++++++
 .../protonvpn-nm-lib/default.nix              | 69 +++++++++++++++++++
 .../protonvpn-nm-lib/gi-path-patch.patch      |  8 +++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/protonvpn-nm-lib/binary-paths.patch
 create mode 100644 pkgs/development/python-modules/protonvpn-nm-lib/default.nix
 create mode 100644 pkgs/development/python-modules/protonvpn-nm-lib/gi-path-patch.patch

diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/binary-paths.patch b/pkgs/development/python-modules/protonvpn-nm-lib/binary-paths.patch
new file mode 100644
index 000000000000..89dc1f3d0a0d
--- /dev/null
+++ b/pkgs/development/python-modules/protonvpn-nm-lib/binary-paths.patch
@@ -0,0 +1,25 @@
+--- a/protonvpn_nm_lib/core/subprocess_wrapper.py
++++ b/protonvpn_nm_lib/core/subprocess_wrapper.py
+@@ -44,11 +44,9 @@
+         binary_short_name => full secure path.
+         """
+         # Look for root-owned directories in the system path in order
+-        for path in os.environ.get('PATH', '').split(os.path.pathsep):
++        for path in "@path@".split(os.path.pathsep):
+             if not os.path.isdir(path):
+                 continue
+-            if not self.is_root_owned(path):
+-                continue
+ 
+             # Check for all the binaries that we haven't matched yet
+             for binary in self._acceptable_binaries.difference(
+@@ -58,9 +56,6 @@
+                 if not os.path.isfile(binary_path_candidate):
+                     continue
+ 
+-                if not self.is_root_owned(binary_path_candidate):
+-                    continue
+-
+                 # We're happy with that one, store it
+                 self._path_to_binaries[binary] = binary_path_candidate
+ 
diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
new file mode 100644
index 000000000000..18997bc6ca82
--- /dev/null
+++ b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, buildPythonPackage
+, isPy27
+, fetchFromGitHub
+, substituteAll
+, networkmanager
+, pkgs
+, ncurses
+, xdg-utils
+, proton-client
+, pyxdg
+, keyring
+, pygobject3
+, jinja2
+, distro
+, systemd
+}:
+
+buildPythonPackage rec {
+  pname = "protonvpn-nm-lib";
+  version = "3.3.2";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "ProtonVPN";
+    repo = "protonvpn-nm-lib";
+    rev = version;
+    sha256 = "1izb9bnvdw36iwmg7mlm7706pk8jg74qh9mcjwvl7vsfvn92jc4j";
+  };
+
+  patches = [
+    # Patches binary paths, also removes two if conditions
+    # that check if the binaries are owned by root
+    (substituteAll {
+      src = ./binary-paths.patch;
+      path = lib.makeBinPath [ networkmanager pkgs.systemd ncurses xdg-utils ];
+    })
+    # Patches the gi repository path of networkmanager
+    # into the search path used in the library
+    (substituteAll {
+      src = ./gi-path-patch.patch;
+      networkmanager_path = "${networkmanager}/lib/girepository-1.0";
+    })
+  ];
+
+  # Fails because it attempts to connect to DBUS
+  doCheck = false;
+
+  # Disabled because importing creates a log folder
+  # pythonImportsCheck = [ "protonvpn_nm_lib.api" ];
+
+  propagatedBuildInputs = [
+    proton-client
+    pyxdg
+    keyring
+    pygobject3
+    jinja2
+    distro
+    systemd
+  ];
+
+  meta = with lib; {
+    description = "ProtonVPN NM Library";
+    homepage = "https://github.com/ProtonVPN/protonvpn-nm-lib";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ nkje ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/gi-path-patch.patch b/pkgs/development/python-modules/protonvpn-nm-lib/gi-path-patch.patch
new file mode 100644
index 000000000000..386fec09c021
--- /dev/null
+++ b/pkgs/development/python-modules/protonvpn-nm-lib/gi-path-patch.patch
@@ -0,0 +1,8 @@
+--- a/protonvpn_nm_lib/__init__.py
++++ b/protonvpn_nm_lib/__init__.py
+@@ -0,0 +1,5 @@
++import gi
++gi.require_version('GIRepository', '2.0')
++from gi.repository import GIRepository
++repo = GIRepository.Repository.get_default()
++repo.prepend_search_path('@networkmanager_path@')
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13d7435c6d35..48a2f1889d2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5591,6 +5591,8 @@ in {
 
   proton-client = callPackage ../development/python-modules/proton-client { };
 
+  protonvpn-nm-lib = callPackage ../development/python-modules/protonvpn-nm-lib { };
+
   prov = callPackage ../development/python-modules/prov { };
 
   prox-tv = callPackage ../development/python-modules/prox-tv { };
