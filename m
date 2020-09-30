From: "Joe Lancaster" <joe.a.lancas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixadd: init at v1.0.0
Date: Wed, 30 Sep 2020 19:03:41 +0000
Message-ID: <99190.patch.56952640fc7d@nixpkgs.nixlore.dev>
In-Reply-To: <99190@nixpkgs.nixlore.dev>
References: <99190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99190/commits/56952640fc7d9547c984a5835876be27276fa92e
X-GitHub-Login: JoeLancaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixadd/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/nix/nixadd/default.nix

diff --git a/pkgs/tools/nix/nixadd/default.nix b/pkgs/tools/nix/nixadd/default.nix
new file mode 100644
index 000000000000..da528e2c3d20
--- /dev/null
+++ b/pkgs/tools/nix/nixadd/default.nix
@@ -0,0 +1,24 @@
+{stdenv, fetchFromGitHub, gcc}:
+
+stdenv.mkDerivation rec {
+  pname = "nixadd";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "JoeLancaster";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "120jxmvalcb68qhywa1izlimchgvzgjpbdsv907iyd9fpmwli7kf";
+  };
+  installPhase = ''
+                 mkdir -p $out
+                 make DESTDIR=$out install
+                 '';
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/joelancaster/nixadd";
+    description = "Adds packages declaratively on the command line";
+    licence = licence.gpl3;
+    maintainers = with maintainers; [ joelancaster ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74d17ec44be2..a067758f0ff1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27304,6 +27304,8 @@ in
 
   nixpkgs-fmt = callPackage ../tools/nix/nixpkgs-fmt { };
 
+  nixadd = callPackage ../tools/nix/nixadd { };
+
   rnix-hashes = callPackage ../tools/nix/rnix-hashes { };
 
   nixos-artwork = callPackage ../data/misc/nixos-artwork { };
