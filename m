From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gusmobile: init at unstable-2020-03-17
Date: Sun, 07 Feb 2021 01:05:38 +0000
Message-ID: <112245.patch.28bf8d8acc81@nixpkgs.nixlore.dev>
In-Reply-To: <112245@nixpkgs.nixlore.dev>
References: <112245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112245/commits/28bf8d8acc81d1b913f03fb16030c70dbd8ae7f2
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A gemini protocol python library. This is needed for the CAPCOM gemini
feed aggregator.

Signed-off-by: William Casarin <jb55@jb55.com>
Reviewed-by: Matthias Beyer <mail@beyermatthias.de>
Reviewed-by: Xinglu Chen <public@yoctocell.xyz>
Message-Id: 20210206005608.10821-1-jb55@jb55.com
Link: https://lists.sr.ht/~andir/nixpkgs-dev/patches/20061
---
 .../python-modules/gusmobile/default.nix      | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/gusmobile/default.nix

diff --git a/pkgs/development/python-modules/gusmobile/default.nix b/pkgs/development/python-modules/gusmobile/default.nix
new file mode 100644
index 000000000000..69aa41c67c69
--- /dev/null
+++ b/pkgs/development/python-modules/gusmobile/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchgit }:
+
+buildPythonPackage {
+  pname = "gusmobile";
+  version = "unstable-2020-03-17";
+
+  src = fetchgit {
+    url = "https://git.carcosa.net/jmcbray/gusmobile.git";
+    rev = "0a09aaaf00578d1389a4aa6b15f5c64867e0f8ca";
+    sha256 = "0wpvfk5kj23r83xfha6kidsh5c7y143y9ximlx3h92hih7rpskmn";
+  };
+
+  meta = with lib; {
+    homepage = "https://git.carcosa.net/jmcbray/gusmobile";
+    description = "A simple library for making Gemini protocol requests";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d66eaaa5b0a..d2694d873d33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2841,6 +2841,8 @@ in {
 
   gumath = callPackage ../development/python-modules/gumath { };
 
+  gusmobile = callPackage ../development/python-modules/gusmobile { };
+
   gunicorn = if isPy27 then
     callPackage ../development/python-modules/gunicorn/19.nix { }
   else
