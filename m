From: "Jonas Bucher" <j.bucher.mn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] newm: init at 0.2
Date: Sun, 02 Jan 2022 21:28:09 +0000
Message-ID: <153264.patch.1a80184bfe83@nixpkgs.nixlore.dev>
In-Reply-To: <153264@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264/commits/1a80184bfe83ace6e1c4e6a9051ad86b2ba209bc
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/newm/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/window-managers/newm/default.nix

diff --git a/pkgs/applications/window-managers/newm/default.nix b/pkgs/applications/window-managers/newm/default.nix
new file mode 100644
index 000000000000..96451b305e2b
--- /dev/null
+++ b/pkgs/applications/window-managers/newm/default.nix
@@ -0,0 +1,44 @@
+{ lib,
+fetchFromGitHub,
+python3Packages,
+bash,
+pywm,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "newm";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "jbuchermn";
+    repo = "newm";
+    rev = "b6ef102";
+    sha256 = "sha256-0nAjQxcZIuenFddpXqfatEvekwTnGIQUzAyhziMJLR4=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pywm
+    pycairo
+    psutil
+    websockets
+    python-pam
+    pyfiglet
+    fuzzywuzzy
+  ];
+
+  # Skip this as it tries to start the compositor
+  setuptoolsCheckPhase = "true";
+
+  LC_ALL = "en_US.UTF-8";
+
+  meta =  with lib; {
+    description = "Wayland compositor";
+    longDescription = ''
+      Tiling Wayland compositor written with touchpads and laptops in mind.
+    '';
+    homepage = "https://github.com/jbuchermn/newm";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jbuchermn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e03e2afd50f..eb87d5b71db7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34214,4 +34214,5 @@ with pkgs;
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
   pywm = callPackage ../development/python-modules/pywm {};
+  newm = callPackage ../applications/window-managers/newm {};
 }
