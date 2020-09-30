From: "Joe Lancaster" <joe.a.lancas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixadd: init at v1.0.0
Date: Wed, 30 Sep 2020 17:04:43 +0000
Message-ID: <99185.patch.5b9e98eede28@nixpkgs.nixlore.dev>
In-Reply-To: <99185@nixpkgs.nixlore.dev>
References: <99185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99185/commits/5b9e98eede28766eb9614d0e9d5d6355c7d27c90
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
index 000000000000..e268f080ef55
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
+    homepage = "https://github.com/${owner}/${pname}";
+    description = "Adds packages declaratively on the command line";
+    licence = licence.gpl3;
+    maintainers = with maintainers; [ joelancaster ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74d17ec44be2..2123d267c9ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27300,6 +27300,8 @@ in
 
   nix-simple-deploy = callPackage ../tools/package-management/nix-simple-deploy { };
 
+  nixadd = callPackage ../tools/nix/nixadd { };
+
   nixfmt = haskell.lib.justStaticExecutables haskellPackages.nixfmt;
 
   nixpkgs-fmt = callPackage ../tools/nix/nixpkgs-fmt { };
