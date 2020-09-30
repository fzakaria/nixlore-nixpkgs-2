From: "Jared Tobin" <jared@jtobin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grb: init at unstable-2020-02-15
Date: Wed, 30 Sep 2020 23:43:49 +0000
Message-ID: <99208.patch.9e575b959089@nixpkgs.nixlore.dev>
In-Reply-To: <99208@nixpkgs.nixlore.dev>
References: <99208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99208/commits/9e575b9590897f21433554be38fea0843f77555a
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/grb/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/grb/default.nix

diff --git a/pkgs/applications/misc/grb/default.nix b/pkgs/applications/misc/grb/default.nix
new file mode 100644
index 000000000000..6896fb958890
--- /dev/null
+++ b/pkgs/applications/misc/grb/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, fetchpatch }:
+
+stdenv.mkDerivation rec {
+  pname = "grb";
+  version = "unstable-2020-02-15";
+
+  src = fetchFromGitHub {
+    owner = "LukeSmithxyz";
+    repo = pname;
+    rev = "e27769a14401b385553b1df7b4cf027bbed0144b";
+    sha256 = "1gxg1aj83c7nc272rnxvhadbjadf0fpd4pd4xd2rbwbg80aihh1j";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Greek Bible on the Command Line";
+    homepage = "https://github.com/LukeSmithxyz/grb";
+    license = licenses.publicDomain;
+    maintainers = [ maintainers.jtobin ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95d9f125e473..ed15085e72d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -230,6 +230,8 @@ in
 
   digitalbitbox = libsForQt514.callPackage ../applications/misc/digitalbitbox { };
 
+  grb = callPackage ../applications/misc/grb { };
+
   grsync = callPackage ../applications/misc/grsync { };
 
   dockerTools = callPackage ../build-support/docker {
