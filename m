From: =?utf-8?q?Sol=C3=A8ne_Rapenne?= <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geomyidae: init at 0.34 register myself as maintainer
Date: Sat, 26 Sep 2020 11:44:40 +0000
Message-ID: <98851.patch.e76fe3ded6fa@nixpkgs.nixlore.dev>
In-Reply-To: <98851@nixpkgs.nixlore.dev>
References: <98851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98851/commits/e76fe3ded6fab0de6b42bbecbd8c31b3ca17c45f
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 ++++++
 pkgs/servers/gopher/geomyidae/default.nix | 24 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/gopher/geomyidae/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cbff5670550c..693007dcf72a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7955,6 +7955,12 @@
     githubId = 2157287;
     name = "sohalt";
   };
+  solene = {
+    email = "solene@perso.pw";
+    github = "rapenne-s";
+    githubId = 248016;
+    name = "Solène Rapenne";
+  };
   solson = {
     email = "scott@solson.me";
     github = "solson";
diff --git a/pkgs/servers/gopher/geomyidae/default.nix b/pkgs/servers/gopher/geomyidae/default.nix
new file mode 100644
index 000000000000..cccfb67ec9c5
--- /dev/null
+++ b/pkgs/servers/gopher/geomyidae/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, libressl }:
+
+stdenv.mkDerivation rec {
+
+  pname = "geomyidae";
+  version = "0.34";
+
+  src = fetchgit {
+    url = "git://bitreich.org/geomyidae";
+    rev = version;
+    sha256 = "0sbfc7s7575jgsgn6q9fn63j1k2vw0w52k6bixx4f7cyx0sj2p94";
+  };
+
+  buildInputs = [ libressl ];
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "A gopher daemon for Linux/BSD";
+    homepage = "gopher://bitreich.org/1/scm/geomyidae";
+    license = licenses.mit;
+    maintainers = [ maintainers.solene ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b1d6353b04f..59c4f5e7961e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3913,6 +3913,8 @@ in
 
   genimage = callPackage ../tools/filesystems/genimage { };
 
+  geomyidae = callPackage ../servers/gopher/geomyidae {};
+
   geonkick = callPackage ../applications/audio/geonkick {};
 
   gerrit = callPackage ../applications/version-management/gerrit { };
