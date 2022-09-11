From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fusumaPlugins.sendkey: init at 0.6.4
Date: Sun, 11 Sep 2022 14:29:00 +0000
Message-ID: <190783.patch.8debbfe20ada@nixpkgs.nixlore.dev>
In-Reply-To: <190783@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783/commits/8debbfe20ada0885df44c9f69143fa3022be0957
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fusuma/fusuma-plugin-sendkey/Gemfile      |  2 ++
 .../fusuma/fusuma-plugin-sendkey/Gemfile.lock | 17 ++++++++++
 .../fusuma/fusuma-plugin-sendkey/gemset.nix   | 33 +++++++++++++++++++
 pkgs/tools/inputmethods/fusuma/plugins.nix    | 23 +++++++++++++
 4 files changed, 75 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/gemset.nix

diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile
new file mode 100644
index 000000000000..30f13f095710
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'fusuma-plugin-sendkey'
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile.lock
new file mode 100644
index 000000000000..8685d84bbe9e
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    fusuma (2.4.1)
+    fusuma-plugin-sendkey (0.6.4)
+      fusuma (~> 2.0)
+      revdev
+    revdev (0.2.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fusuma-plugin-sendkey
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/gemset.nix b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/gemset.nix
new file mode 100644
index 000000000000..774b4e1499e0
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-sendkey/gemset.nix
@@ -0,0 +1,33 @@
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
+  fusuma-plugin-sendkey = {
+    dependencies = ["fusuma" "revdev"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "091w1mjankn5iymawqjsn23qmjl7alvlrjsy602d77xsmakbv582";
+      type = "gem";
+    };
+    version = "0.6.4";
+  };
+  revdev = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1b6zg6vqlaik13fqxxcxhd4qnkfgdjnl4wy3a1q67281bl0qpsz9";
+      type = "gem";
+    };
+    version = "0.2.1";
+  };
+}
diff --git a/pkgs/tools/inputmethods/fusuma/plugins.nix b/pkgs/tools/inputmethods/fusuma/plugins.nix
index 2a4b9cfbd47e..bd73de549924 100644
--- a/pkgs/tools/inputmethods/fusuma/plugins.nix
+++ b/pkgs/tools/inputmethods/fusuma/plugins.nix
@@ -38,4 +38,27 @@
       platforms = platforms.linux;
     };
   };
+
+  sendkey = bundlerApp {
+    pname = "fusuma-plugin-sendkey";
+    gemdir = ./fusuma-plugin-sendkey;
+    exes = [ "fusuma-sendkey" ];
+    
+    nativeBuildInputs = [ makeWrapper ];
+    
+    postBuild = ''
+    wrapProgram "$out/bin/fusuma-sendkey" \
+      --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
+    '';
+    
+    passthru.updateScript = bundlerUpdateScript "fusuma-plugin-sendkey";
+    
+    meta = with lib; {
+      description = "Send virtual keyboard events plugin for Fusuma";
+      homepage = "https://github.com/iberianpig/fusuma-plugin-sendkey";
+      license = licenses.mit;
+      maintainers = with maintainers; [ lazygeniusman ];
+      platforms = platforms.linux;
+    };
+  };
 }
