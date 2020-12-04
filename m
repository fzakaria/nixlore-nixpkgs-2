From: "Mat Marini" <mat@marini.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmqcc: init at unstable-2020-10-27
Date: Fri, 04 Dec 2020 19:13:24 +0000
Message-ID: <105903.patch.68f1e82b6383@nixpkgs.nixlore.dev>
In-Reply-To: <105903@nixpkgs.nixlore.dev>
References: <105903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105903/commits/68f1e82b6383b15d5dca82ba1e5d779cdabba60e
X-GitHub-Login: illiusdope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gmqcc/default.nix | 33 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/compilers/gmqcc/default.nix

diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
new file mode 100644
index 000000000000..1b038aecbad8
--- /dev/null
+++ b/pkgs/development/compilers/gmqcc/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "gmqcc";
+  version = "unstable-2020-10-27";
+
+  src = fetchFromGitHub {
+    owner = "graphitemaster";
+    repo = "gmqcc";
+    rev = "237722c0b2065f3abf32f479fffaf59105dff150";
+    sha256 = "0awmrj1s9j04vwzjv28jqdpwfzlazwkdllfg0hqj8bms5pjpqld1";
+  };
+
+  doCheck = true;
+
+  installPhase = ''
+    # Install Binaries
+    mkdir -pv $out/bin
+    cp -v {gmqcc,qcvm} $out/bin/
+
+    # Install man pages
+    mkdir -pv $out/share/man/man1
+    cp -v doc/{gmqcc,qcvm}.1 $out/share/man/man1/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://graphitemaster.github.io/gmqcc/index.html";
+    description = "An improved QuakeC compiler";
+    license = with licenses; [ mit ];
+    platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [ illiusdope ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee84e482e99a..1ca2048087ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2183,6 +2183,8 @@ in
 
   gdrive = callPackage ../applications/networking/gdrive { };
 
+  gmqcc = callPackage ../development/compilers/gmqcc { };
+
   go-chromecast = callPackage ../applications/video/go-chromecast { };
 
   go-rice = callPackage ../tools/misc/go.rice {};
