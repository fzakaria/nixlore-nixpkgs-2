From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacenavd: init at 0.8
Date: Sat, 09 Jan 2021 09:22:33 +0000
Message-ID: <108838.patch.78b9bceed668@nixpkgs.nixlore.dev>
In-Reply-To: <108838@nixpkgs.nixlore.dev>
References: <108838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108838/commits/78b9bceed668275ff5e27c6a317d04cf23a0246b
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/spacenavd/default.nix | 28 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/misc/drivers/spacenavd/default.nix

diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
new file mode 100644
index 000000000000..76bc8269fd99
--- /dev/null
+++ b/pkgs/misc/drivers/spacenavd/default.nix
@@ -0,0 +1,28 @@
+{ fetchFromGitHub, stdenv, libX11, libXi }:
+
+with stdenv.lib;
+
+let
+  pname = "spacenavd";
+  version = "0.8";
+in
+
+stdenv.mkDerivation {
+  name = "${pname}-${version}";
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-jkkmHd5Vk6Pyd6otEgTXh4WwMqJ6fkts0enux0pl4P8=";
+  };
+
+  buildInputs = [ libX11 libXi ];
+
+  meta = {
+    description = "Free user-space driver for 6-dof space-mice. ";
+    maintainers = [ maintainers.leenaars ];
+    platforms = platforms.unix;
+    license = licenses.gpl3;
+    homepage = "http://spacenav.sourceforge.net/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 620a4bbba432..820d6b36ba18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7568,6 +7568,8 @@ in
 
   sozu = callPackage ../servers/sozu { };
 
+  spacenavd = callPackage ../misc/drivers/spacenavd { };
+
   sparsehash = callPackage ../development/libraries/sparsehash { };
 
   spectre-meltdown-checker = callPackage ../tools/security/spectre-meltdown-checker { };
