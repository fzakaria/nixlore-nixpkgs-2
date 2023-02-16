From: "joerdav" <joe.davidson.21111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xc: init at 0.0.154
Date: Thu, 16 Feb 2023 13:29:15 +0000
Message-ID: <216638.patch.83a04de6ac00@nixpkgs.nixlore.dev>
In-Reply-To: <216638@nixpkgs.nixlore.dev>
References: <216638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216638/commits/83a04de6ac00bb081498e3515adfc501b6a2e0bc
X-GitHub-Login: joerdav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/development/tools/xc/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/xc/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 00a92b32e2bc..ea885365cb2c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7154,6 +7154,12 @@
     github = "joepie91";
     githubId = 1663259;
   };
+  joerdav = {
+    email = "joe.davidson.21111@gmail.com";
+    github = "joerdav";
+    name = "Joe Davidson";
+    githubId = 19927761;
+  };
   joesalisbury = {
     email = "salisbury.joseph@gmail.com";
     github = "JosephSalisbury";
diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
new file mode 100644
index 000000000000..7a2e6dd83c49
--- /dev/null
+++ b/pkgs/development/tools/xc/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "xc";
+  version = "0.0.154";
+
+  src = fetchFromGitHub {
+    owner = "joerdav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-GJBSPO0PffGdGAHofd1crEFXJi2xqgd8Vk2/g4ff+E4=";
+  };
+
+  vendorHash = "sha256-XDJdCh6P8ScSvxY55ExKgkgFQqmBaM9fMAjAioEQ0+s=";
+
+  meta = with lib; {
+    homepage = "https://xcfile.dev/";
+    description = "Markdown defined task runner";
+    license = licenses.mit;
+    maintainers = with maintainers; [ joerdav ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aca6ca3afb46..55b120e41ef3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3487,6 +3487,8 @@ with pkgs;
 
   waypoint = callPackage ../applications/networking/cluster/waypoint { };
 
+  xc = callPackage ../development/tools/xc { };
+
   xcodeenv = callPackage ../development/mobile/xcodeenv { };
 
   gomobile = callPackage ../development/mobile/gomobile { };
