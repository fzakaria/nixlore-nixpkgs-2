From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feed2imap: init at 1.3.3
Date: Fri, 17 Feb 2023 14:33:31 +0000
Message-ID: <216813.patch.afd09d17aeb1@nixpkgs.nixlore.dev>
In-Reply-To: <216813@nixpkgs.nixlore.dev>
References: <216813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216813/commits/afd09d17aeb11501fedeb24e7a8da30f71391523
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/feed2imap/Gemfile  |  3 +
 .../feedreaders/feed2imap/Gemfile.lock        | 21 +++++++
 .../feedreaders/feed2imap/default.nix         | 24 ++++++++
 .../feedreaders/feed2imap/gemset.nix          | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 105 insertions(+)
 create mode 100644 pkgs/applications/networking/feedreaders/feed2imap/Gemfile
 create mode 100644 pkgs/applications/networking/feedreaders/feed2imap/Gemfile.lock
 create mode 100644 pkgs/applications/networking/feedreaders/feed2imap/default.nix
 create mode 100644 pkgs/applications/networking/feedreaders/feed2imap/gemset.nix

diff --git a/pkgs/applications/networking/feedreaders/feed2imap/Gemfile b/pkgs/applications/networking/feedreaders/feed2imap/Gemfile
new file mode 100644
index 000000000000..903cf6df45f8
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/feed2imap/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+
+gem 'feed2imap'
diff --git a/pkgs/applications/networking/feedreaders/feed2imap/Gemfile.lock b/pkgs/applications/networking/feedreaders/feed2imap/Gemfile.lock
new file mode 100644
index 000000000000..67e66c6e27a6
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/feed2imap/Gemfile.lock
@@ -0,0 +1,21 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    feed2imap (1.3.3)
+      rmail (>= 1.1.4)
+      ruby-feedparser (>= 0.9)
+    ffi (1.15.5)
+    magic (0.2.9)
+      ffi (>= 0.6.3)
+    rmail (1.1.4)
+    ruby-feedparser (0.11.0)
+      magic
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  feed2imap
+
+BUNDLED WITH
+   2.3.24
diff --git a/pkgs/applications/networking/feedreaders/feed2imap/default.nix b/pkgs/applications/networking/feedreaders/feed2imap/default.nix
new file mode 100644
index 000000000000..86d7a92aaff7
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/feed2imap/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, bundlerApp
+, bundlerUpdateScript
+}:
+
+bundlerApp {
+  pname = "feed2imap";
+  gemdir = ./.;
+  exes = [
+    "feed2imap"
+    "feed2imap-opmlimport"
+    "feed2imap-cleaner"
+    "feed2imap-dumpconfig"
+  ];
+
+  passthru.updateScript = bundlerUpdateScript "feed2imap";
+
+  meta = with lib; {
+    description = "feed aggregator (RSS/Atom) which puts items on a IMAP mail server";
+    homepage = "https://github.com/feed2imap/feed2imap";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ nomeata ];
+  };
+}
diff --git a/pkgs/applications/networking/feedreaders/feed2imap/gemset.nix b/pkgs/applications/networking/feedreaders/feed2imap/gemset.nix
new file mode 100644
index 000000000000..ced5039fd819
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/feed2imap/gemset.nix
@@ -0,0 +1,55 @@
+{
+  feed2imap = {
+    dependencies = ["rmail" "ruby-feedparser"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rsc0himmspsi4m9k2nhk54cz6xijyk8smaj02m3cf9hs57l9gx8";
+      type = "gem";
+    };
+    version = "1.3.3";
+  };
+  ffi = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1862ydmclzy1a0cjbvm8dz7847d9rch495ib0zb64y84d3xd4bkg";
+      type = "gem";
+    };
+    version = "1.15.5";
+  };
+  magic = {
+    dependencies = ["ffi"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "18vkdq2748wxg0kr923fbhx92wikh2dwv2hp8xind57qs7gn26pr";
+      type = "gem";
+    };
+    version = "0.2.9";
+  };
+  rmail = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0m5npkmv764m725wzjzasgf3k8q5anf3vfr6k2cac1xj6jc8lcqi";
+      type = "gem";
+    };
+    version = "1.1.4";
+  };
+  ruby-feedparser = {
+    dependencies = ["magic"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vs9xqjp9a4a0342sqnn79fjgp3jdx7nldpi009dwjydmv4y4lfr";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3387a6615d12..63bd431d1724 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11616,6 +11616,8 @@ with pkgs;
 
   rsstail = callPackage ../applications/networking/feedreaders/rsstail { };
 
+  feed2imap = callPackage ../applications/networking/feedreaders/feed2imap { };
+
   rubber = callPackage ../tools/typesetting/rubber { };
 
   rubocop = rubyPackages.rubocop;
