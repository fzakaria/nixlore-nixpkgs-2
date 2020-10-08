From: "CreativeCactus" <CreativeCactus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat/ Added nb
Date: Thu, 08 Oct 2020 08:54:27 +0000
Message-ID: <100019.patch.9bd0d616e178@nixpkgs.nixlore.dev>
In-Reply-To: <100019@nixpkgs.nixlore.dev>
References: <100019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100019/commits/9bd0d616e178dd797d7f73ebe5f195b4b61c3489
X-GitHub-Login: CreativeCactus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix  | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/nb/default.nix

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
new file mode 100644
index 000000000000..a2300d413389
--- /dev/null
+++ b/pkgs/tools/misc/nb/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit }:
+
+let
+  version = "5.5.1";
+  name = "nb-${version}";
+in stdenv.mkDerivation {
+  inherit name;
+
+  src = fetchgit {
+    url    = "https://github.com/xwmx/nb.git";
+    rev    = version;
+    sha256 = "LXgLzO+rPCalkWBF79U2Y8r+wtTfSMMuHRYlT/wKd3g=";
+  };
+
+  dontBuild = true;
+ 
+  installPhase = ''
+    mkdir -p $out/bin ;
+    chmod +x nb ;
+    cp nb $out/bin/nb ;
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/xwmx/nb";
+    description = "A command line note-taking, bookmarking, archiving, and knowledge base application.";
+    license = licenses.agpl3Only;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b9a206e1803..8306700555dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2274,6 +2274,8 @@ in
 
   mq-cli = callPackage ../tools/system/mq-cli { };
 
+  nb = callPackage ../tools/misc/nb { };
+
   nextdns = callPackage ../applications/networking/nextdns { };
 
   nfdump = callPackage ../tools/networking/nfdump { };
