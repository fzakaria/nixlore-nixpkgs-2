From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logtop: init at 0.7
Date: Sun, 04 Oct 2020 21:04:20 +0000
Message-ID: <99593.patch.82535188259d@nixpkgs.nixlore.dev>
In-Reply-To: <99593@nixpkgs.nixlore.dev>
References: <99593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99593/commits/82535188259dcdc1f447f1fd85046d3934cf5767
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  4 ++--
 pkgs/tools/misc/logtop/default.nix | 34 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 3 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/misc/logtop/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 55b552ce1b25..bcbea3529cbc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9740,8 +9740,8 @@
     github = "starcraft66";
     githubId = 1858154;
     keys = [{
-      "rsa4096/0x9D98CDACFF04FD78"
-      "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78"
+      longkeyid = "rsa4096/0x9D98CDACFF04FD78";
+      fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78";
     }];
   };
 }
diff --git a/pkgs/tools/misc/logtop/default.nix b/pkgs/tools/misc/logtop/default.nix
new file mode 100644
index 000000000000..76c287fe391c
--- /dev/null
+++ b/pkgs/tools/misc/logtop/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, ncurses, uthash, pkg-config }:
+
+stdenv.mkDerivation {
+  name = "logtop-0.7";
+
+  src = fetchFromGitHub {
+    rev = "a0935ab2e7056feb3e8a90f5129990c9b335a587";
+    owner = "JulienPalard";
+    repo  ="logtop";
+    sha256 = "1f8vk9gybldxvc0kwz38jxmwvzwangsvlfslpsx8zf04nvbkqi12";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ ncurses uthash ];
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  postConfigure = ''
+    substituteInPlace Makefile --replace /usr ""
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Displays a real-time count of strings received from stdin.";
+    longDescription = ''
+      logtop displays a real-time count of strings received from stdin.
+      It can be useful in some cases, like getting the IP flooding your
+      server or the top buzzing article of your blog
+    '';
+    license = licenses.bsd2;
+    homepage = "https://github.com/JulienPalard/logtop";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.starcraft66 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b4682f5c555..86ba05623e1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27031,6 +27031,8 @@ in
 
   idsk = callPackage ../tools/filesystems/idsk { };
 
+  logtop = callPackage ../tools/misc/logtop { };
+
   igraph = callPackage ../development/libraries/igraph { };
 
   igprof = callPackage ../development/tools/misc/igprof { };
