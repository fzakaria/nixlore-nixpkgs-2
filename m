From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add mpris-server
Date: Fri, 03 Sep 2021 02:12:42 +0000
Message-ID: <136540.patch.188413e44f16@nixpkgs.nixlore.dev>
In-Reply-To: <136540@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540/commits/188413e44f1633a35808cab392cda7fb1f7db7b8
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpris-server/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/mpris-server/default.nix

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
new file mode 100644
index 000000000000..40563b2a0395
--- /dev/null
+++ b/pkgs/development/python-modules/mpris-server/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchPypi, buildPythonPackage, emoji, pygobject3, unidecode, typing-extensions, pydbus }:
+
+buildPythonPackage rec {
+  pname = "mpris_server";
+  version = "0.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wgipcp53nz5klr0cgi0gz2bsnyhz3jmxkmbg1kd8cnf8zrwqyd7";
+  };
+
+  propagatedBuildInputs = [
+    emoji
+    pydbus
+    pygobject3
+    typing-extensions
+    unidecode
+  ];
+
+  # no tests available
+  #doCheck = false;
+  #pythonImportsCheck = [ "pychromecast" ];
+
+  meta = with lib; {
+    description = "Publish a MediaPlayer2 MPRIS device to D-Bus.";
+    homepage    = "https://github.com/alexdelorenzo/mpris_server/";
+    license     = licenses.agpl3Plus;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 615a30db584c..76cd8c255d6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4664,6 +4664,8 @@ in {
 
   mpmath = callPackage ../development/python-modules/mpmath { };
 
+  mpris-server = callPackage ../development/python-modules/mpris-server { };
+
   mpv = callPackage ../development/python-modules/mpv {
     inherit (pkgs) mpv;
   };
