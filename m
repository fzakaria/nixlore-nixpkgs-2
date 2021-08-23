From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redtimer: init at unstable-2021-08-01
Date: Mon, 23 Aug 2021 22:31:20 +0000
Message-ID: <135479.patch.3dd3c78ea9ef@nixpkgs.nixlore.dev>
In-Reply-To: <135479@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479/commits/3dd3c78ea9ef2c11f7ae713fd2d7f7dd2ce2fc70
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/redtimer/Gemfile      |  3 ++
 pkgs/tools/misc/redtimer/Gemfile.lock | 15 ++++++++
 pkgs/tools/misc/redtimer/default.nix  | 55 +++++++++++++++++++++++++++
 pkgs/tools/misc/redtimer/gemset.nix   | 22 +++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 5 files changed, 97 insertions(+)
 create mode 100644 pkgs/tools/misc/redtimer/Gemfile
 create mode 100644 pkgs/tools/misc/redtimer/Gemfile.lock
 create mode 100644 pkgs/tools/misc/redtimer/default.nix
 create mode 100644 pkgs/tools/misc/redtimer/gemset.nix

diff --git a/pkgs/tools/misc/redtimer/Gemfile b/pkgs/tools/misc/redtimer/Gemfile
new file mode 100644
index 000000000000..8b56786d0fc7
--- /dev/null
+++ b/pkgs/tools/misc/redtimer/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+gem 'ffi'
+gem 'curses'
diff --git a/pkgs/tools/misc/redtimer/Gemfile.lock b/pkgs/tools/misc/redtimer/Gemfile.lock
new file mode 100644
index 000000000000..aea301a93f07
--- /dev/null
+++ b/pkgs/tools/misc/redtimer/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    curses (1.4.2)
+    ffi (1.15.3)
+
+PLATFORMS
+  x86_64-linux
+
+DEPENDENCIES
+  curses
+  ffi
+
+BUNDLED WITH
+   2.2.20
diff --git a/pkgs/tools/misc/redtimer/default.nix b/pkgs/tools/misc/redtimer/default.nix
new file mode 100644
index 000000000000..4a08a8d1f364
--- /dev/null
+++ b/pkgs/tools/misc/redtimer/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, ruby
+, bundlerEnv
+, livesplit-core
+, ncurses
+, toilet
+}:
+
+let
+  gems = bundlerEnv {
+    name = "redtimer-env";
+    gemdir = ./.;
+    inherit ruby;
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "redtimer";
+  version = "unstable-2021-08-01";
+
+  src = fetchFromGitHub {
+    owner = "cout";
+    repo = pname;
+    rev = "ab5ac1b527d670bc390456d68f3520cd8bd8e1cc";
+    sha256 = "1ghlqir088azr65nzbaw2i2g4k417rfx5n8h2c3pywysv2vfxk0y";
+  };
+
+  preConfigure = ''
+    ln -s ${livesplit-core}/lib/liblivesplit_core.so .
+    ln -s ${livesplit-core}/lib/bindings/LiveSplitCore.rb .
+  '';
+
+  nativeBuildInputs = [ makeWrapper ruby gems toilet ];
+  buildInputs = [ ncurses ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,share}
+    cp -r * $out/share
+
+    makeWrapper ${gems}/bin/bundle $out/bin/redtimer \
+      --add-flags "exec ${ruby}/bin/ruby $out/share/bin/redtimer.rb" \
+      --suffix PATH : ${lib.makeBinPath [ toilet ] } \
+      --run "cd $out/share" # Depends on being ran from the projects root
+  '';
+
+  meta = with lib; {
+    description = "A speedrunning timer for the terminal with support for autosplitting";
+    homepage = "https://github.com/cout/redtimer";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.ivar ];
+  };
+}
diff --git a/pkgs/tools/misc/redtimer/gemset.nix b/pkgs/tools/misc/redtimer/gemset.nix
new file mode 100644
index 000000000000..9aeec37c4923
--- /dev/null
+++ b/pkgs/tools/misc/redtimer/gemset.nix
@@ -0,0 +1,22 @@
+{
+  curses = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0j00s12wn9ai2qinbmzak6v0173cldqllnzs2s2id7gl45py2s75";
+      type = "gem";
+    };
+    version = "1.4.2";
+  };
+  ffi = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wgvaclp4h9y8zkrgz8p2hqkrgr4j7kz0366mik0970w532cbmcq";
+      type = "gem";
+    };
+    version = "1.15.3";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b68d671a1174..30a9ca51d1f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -893,6 +893,8 @@ with pkgs;
 
   redfang = callPackage ../tools/networking/redfang { };
 
+  redtimer = callPackage ../tools/misc/redtimer { };
+
   sx-go = callPackage ../tools/security/sx-go { };
 
   tfk8s = callPackage ../tools/misc/tfk8s { };
