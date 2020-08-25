From: "Narek Asadorian" <nasadorian@salesforce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] slackcat: init at 1.6
Date: Tue, 25 Aug 2020 01:46:44 +0000
Message-ID: <96222.patch.c8bdb8ec7bd4@nixpkgs.nixlore.dev>
In-Reply-To: <96222@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222/commits/c8bdb8ec7bd4ee881478cbb352616d799b296415
X-GitHub-Login: nasadorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add callPackage

minor refactor of rev

Update pkgs/tools/networking/slackcat/default.nix

Co-authored-by: Daniel Løvbrøtte Olsen <daniel.olsen99+GitHub@gmail.com>

slackcat: init at 1.6
---
 pkgs/tools/networking/slackcat/default.nix | 20 ++++++
 pkgs/tools/networking/slackcat/deps.nix    | 75 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 97 insertions(+)
 create mode 100644 pkgs/tools/networking/slackcat/default.nix
 create mode 100644 pkgs/tools/networking/slackcat/deps.nix

diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
new file mode 100644
index 000000000000..976d8011c71f
--- /dev/null
+++ b/pkgs/tools/networking/slackcat/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  pname = "slackcat";
+  version = "1.6";
+  goPackagePath = "github.com/bcicen/slackcat";
+  src = fetchFromGitHub {
+    owner = "bcicen";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "1ha9b2dffpxqs159ldqdh1aibn3316xab19vdn2yjgk8r508wm31";
+  };
+  goDeps = ./deps.nix;
+  meta = with stdenv.lib; {
+    description = "CLI utility to post files and command output to slack";
+    homepage = "http://slackcat.chat/";
+    license = licenses.mit;
+    maintainers = with maintainers; [];
+  };
+}
diff --git a/pkgs/tools/networking/slackcat/deps.nix b/pkgs/tools/networking/slackcat/deps.nix
new file mode 100644
index 000000000000..adba09f17de0
--- /dev/null
+++ b/pkgs/tools/networking/slackcat/deps.nix
@@ -0,0 +1,75 @@
+# file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
+[
+  {
+    goPackagePath = "github.com/BurntSushi/toml";
+    fetch = {
+      type = "git";
+      url = "https://github.com/BurntSushi/toml";
+      rev = "v0.3.0";
+      sha256 = "0k7v2i1d2d6si8gswn83qb84czhhia53v2wdy33yz9ppdidxk0ry";
+    };
+  }
+  {
+    goPackagePath = "github.com/bluele/slack";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bluele/slack";
+      rev = "fb5cadcf9ed2";
+      sha256 = "1a9250vf1czs1k5diiaf9d8bxh0dzm5i5lvcyhf2zm6vqxxxcvwg";
+    };
+  }
+  {
+    goPackagePath = "github.com/fatih/color";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/color";
+      rev = "v1.5.0";
+      sha256 = "1hw9hgkfzbzqjhy29pqpk20xggxaqjv45wx8yn69488mw5ph7khh";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-colorable";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "v0.0.9";
+      sha256 = "1nwjmsppsjicr7anq8na6md7b1z84l9ppnlr045hhxjvbkqwalvx";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-isatty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "v0.0.3";
+      sha256 = "06w45aqz2a6yrk25axbly2k5wmsccv8cspb94bfmz4izvw8h927n";
+    };
+  }
+  {
+    goPackagePath = "github.com/skratchdot/open-golang";
+    fetch = {
+      type = "git";
+      url = "https://github.com/skratchdot/open-golang";
+      rev = "75fb7ed4208c";
+      sha256 = "1b67imqbsdvg19vif1q1dfmapxy3v2anagacbql95fwnnw0v8jga";
+    };
+  }
+  {
+    goPackagePath = "github.com/urfave/cli";
+    fetch = {
+      type = "git";
+      url = "https://github.com/urfave/cli";
+      rev = "v1.20.0";
+      sha256 = "0y6f4sbzkiiwrxbl15biivj8c7qwxnvm3zl2dd3mw4wzg4x10ygj";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "a13efeb2fd21";
+      sha256 = "08r1i9ay00n1dydglmz8407fw4nbnly4skp0qmhfwyc1d8pwbgnr";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a5414477e9d..93a62b9ff4c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20955,6 +20955,8 @@ in
 
   slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
 
+  slackcat = callPackage ../tools/networking/slackcat { };
+
   singularity = callPackage ../applications/virtualization/singularity { };
 
   spectmorph = callPackage ../applications/audio/spectmorph { };
