From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chatty: init at 0.1.14
Date: Thu, 06 Aug 2020 21:08:54 +0000
Message-ID: <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
In-Reply-To: <94820@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820/commits/0fda71ac82cb14e45ce3489f0b53434bc5b56584
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/chatty/default.nix     | 68 +++++++++++++++++++
 .../instant-messengers/chatty/wrapper.nix     | 17 +++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 88 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/chatty/default.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/chatty/wrapper.nix

diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
new file mode 100644
index 000000000000..db77c8777122
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/chatty/default.nix
@@ -0,0 +1,68 @@
+{ stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, libhandy
+, gtk3
+, evolution-data-server
+, desktop-file-utils
+, wrapGAppsHook
+, feedbackd
+, sqlite
+, python38
+, pidgin
+, plugins ? []
+, symlinkJoin
+, makeWrapper
+}:
+
+let unwrapped = stdenv.mkDerivation rec {
+  pname = "chatty";
+  version = "0.1.14";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = "chatty";
+    rev = "v${version}";
+    sha256 = "1pln4sw9phiz6ywn0p0mnxwwrbrpqx8f6n5mqnrp8g59dq9g0ww1";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    wrapGAppsHook
+    python38  # needed for postinstall.py
+  ];
+
+  buildInputs = [
+    feedbackd
+    libhandy
+    evolution-data-server
+    gtk3
+    libhandy
+    pidgin  # libpurple
+    sqlite
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson/postinstall.py
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  meta = with stdenv.lib; {
+    description = "XMPP and SMS messaging via libpurple and ModemManager";
+    homepage = "https://source.puri.sm/Librem5/chatty";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ masipcat ];
+    platforms = platforms.linux;
+  };
+};
+in if plugins == [] then unwrapped
+  else import ./wrapper.nix {
+    chatty = unwrapped;
+    inherit makeWrapper symlinkJoin plugins pidgin;
+  }
diff --git a/pkgs/applications/networking/instant-messengers/chatty/wrapper.nix b/pkgs/applications/networking/instant-messengers/chatty/wrapper.nix
new file mode 100644
index 000000000000..367d54a9dc08
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/chatty/wrapper.nix
@@ -0,0 +1,17 @@
+{ symlinkJoin, pidgin, chatty, makeWrapper, plugins }:
+
+let
+  extraArgs = map (x: x.wrapArgs or "") plugins;
+in symlinkJoin {
+  name = "chatty-with-plugins-${chatty.version}";
+
+  paths = [ chatty ] ++ plugins;
+
+  buildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/chatty \
+      --suffix-each PURPLE_PLUGIN_PATH ':' "$out/lib/purple-${pidgin.majorVersion}" \
+      ${toString extraArgs}
+  '';
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 64c2d6f369e3..2e0e7d652531 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -70,6 +70,7 @@ mapAliases ({
   casperjs = throw "casperjs has been removed, it was abandoned by upstream and broken.";
   catfish = xfce.catfish; # added 2019-12-22
   cgmanager = throw "cgmanager was deprecated by lxc and therefore removed from nixpkgs."; # added 2020-06-05
+  chatty-with-plugins = chatty; # added 2020-08-16
   checkbashism = checkbashisms; # added 2016-08-16
   cide = throw "deprecated in 2019-09-11: abandoned by upstream";
   cinepaint = throw "cinepaint has been removed from nixpkgs, as it was unmaintained"; # added 2019-12-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b734174268a0..fd0fad0ace92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19376,6 +19376,8 @@ in
     inherit (python3Packages) python wrapPython pygments markdown;
   };
 
+  chatty = callPackage ../applications/networking/instant-messengers/chatty { };
+
   chirp = callPackage ../applications/radio/chirp { };
 
   browsh = callPackage ../applications/networking/browsers/browsh { };
