From: "^x3ro" <git@x3ro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oh-my-posh: Init at 7.3.0
Date: Wed, 19 Jan 2022 13:43:09 +0000
Message-ID: <155639.patch.16a7b43c1c28@nixpkgs.nixlore.dev>
In-Reply-To: <155639@nixpkgs.nixlore.dev>
References: <155639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155639/commits/16a7b43c1c28d5548bd03da9276903b99df7ef38
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oh-my-posh/default.nix | 46 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 +++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/tools/misc/oh-my-posh/default.nix

diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
new file mode 100644
index 000000000000..da06bffabfee
--- /dev/null
+++ b/pkgs/tools/misc/oh-my-posh/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "oh-my-posh";
+  version = "7.3.0";
+
+  src = fetchFromGitHub {
+    owner = "JanDeDobbeleer";
+    repo = "oh-my-posh";
+    rev = "v${version}";
+    sha256 = "b8+G7LOHHz65rfhBL+IxwJhvA2JJc49gfEJboK0cFpc=";
+  };
+  modRoot = "./src";
+
+  vendorSha256 = "u5rpXEEKCq+FLyM9/LnjfGH5cYDdhYkkGeesNmk5c1U=";
+
+  ldflags = [
+    "-s" "-w"
+    "-X main.Version=${version}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://ohmyposh.dev/";
+    description = "Cross platform, highly customizable and extensible prompt theme engine for any shell";
+    longDescription = ''
+      Features:
+
+      - Shell independent
+      - Git status indications
+      - Failed command indication
+      - Admin indication
+      - Current session indications
+      - Language info
+      - Shell info
+      - Configurable
+      - Fast
+    '';
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ x3ro ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 203a6e9ea12d..348027a0c6fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1023,6 +1023,10 @@ with pkgs;
 
   metapixel = callPackage ../tools/graphics/metapixel { };
 
+  oh-my-posh = callPackage ../tools/misc/oh-my-posh {
+    buildGoModule = buildGo117Module;
+  };
+
   pferd = callPackage ../tools/misc/pferd {};
 
   qflipper = callPackage ../tools/misc/qflipper { };
