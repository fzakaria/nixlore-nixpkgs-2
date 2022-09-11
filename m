From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fusumaPlugins.appmatcher: init at 0.4.0
Date: Sun, 11 Sep 2022 14:28:58 +0000
Message-ID: <190783.patch.e8b45ae378dc@nixpkgs.nixlore.dev>
In-Reply-To: <190783@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783/commits/e8b45ae378dcb02ea8fa44393b90941c3ee14dee
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fusuma/fusuma-plugin-appmatcher/Gemfile   |  2 +
 .../fusuma-plugin-appmatcher/Gemfile.lock     | 20 +++++++++
 .../fusuma-plugin-appmatcher/gemset.nix       | 44 +++++++++++++++++++
 pkgs/tools/inputmethods/fusuma/plugins.nix    | 25 +++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 92 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/gemset.nix
 create mode 100644 pkgs/tools/inputmethods/fusuma/plugins.nix

diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile
new file mode 100644
index 000000000000..e7f73d2c40ac
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'fusuma-plugin-appmatcher'
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile.lock
new file mode 100644
index 000000000000..2f4f07df062b
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/Gemfile.lock
@@ -0,0 +1,20 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    fusuma (2.4.1)
+    fusuma-plugin-appmatcher (0.4.0)
+      fusuma (~> 2.4)
+      rexml
+      ruby-dbus
+    rexml (3.2.5)
+    ruby-dbus (0.18.1)
+      rexml
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fusuma-plugin-appmatcher
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/gemset.nix b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/gemset.nix
new file mode 100644
index 000000000000..7aeb42add96e
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-appmatcher/gemset.nix
@@ -0,0 +1,44 @@
+{
+  fusuma = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rq64grp98w7msjmj24hlxy1jqzqn96r81x4z09aq2v532cgqy4f";
+      type = "gem";
+    };
+    version = "2.4.1";
+  };
+  fusuma-plugin-appmatcher = {
+    dependencies = ["fusuma" "rexml" "ruby-dbus"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0mfl51a5v3ym3v68z94rv92i0g5kkbaqb8f4z5gnbfqdw1gkqi1n";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  rexml = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08ximcyfjy94pm1rhcx04ny1vx2sk0x4y185gzn86yfsbzwkng53";
+      type = "gem";
+    };
+    version = "3.2.5";
+  };
+  ruby-dbus = {
+    dependencies = ["rexml"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1zbxmxq4q1c1hm0bh3vc78d39bcg7w886d11d8rjas6vgw8cdi18";
+      type = "gem";
+    };
+    version = "0.18.1";
+  };
+}
diff --git a/pkgs/tools/inputmethods/fusuma/plugins.nix b/pkgs/tools/inputmethods/fusuma/plugins.nix
new file mode 100644
index 000000000000..57b73f28a4bc
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/plugins.nix
@@ -0,0 +1,25 @@
+{ lib, bundlerApp, bundlerUpdateScript, makeWrapper, fusuma, libinput }:
+{
+  appmatcher = bundlerApp {
+    pname = "fusuma-plugin-appmatcher";
+    gemdir = ./fusuma-plugin-appmatcher;
+    exes = [ "fusuma-appmatcher" ];
+    
+    nativeBuildInputs = [ makeWrapper ];
+    
+    postBuild = ''
+    wrapProgram "$out/bin/fusuma-appmatcher" \
+      --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
+      '';
+      
+    passthru.updateScript = bundlerUpdateScript "fusuma-plugin-appmatcher";
+    
+    meta = with lib; {
+      description = "Configure app-specific gestures plugin for Fusuma";
+      homepage = "https://github.com/iberianpig/fusuma-plugin-appmatcher";
+      license = licenses.mit;
+      maintainers = with maintainers; [ lazygeniusman ];
+      platforms = platforms.linux;
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 684f415348ba..654d826c05ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6549,6 +6549,7 @@ with pkgs;
   fuseiso = callPackage ../tools/filesystems/fuseiso { };
 
   fusuma = callPackage ../tools/inputmethods/fusuma {};
+  fusumaPlugins = recurseIntoAttrs (callPackage ../tools/inputmethods/fusuma/plugins.nix { });
 
   fdbPackages = dontRecurseIntoAttrs (callPackage ../servers/foundationdb {
     openjdk = openjdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
