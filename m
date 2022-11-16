From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlas: init at 0.9.0
Date: Wed, 16 Nov 2022 18:17:05 +0000
Message-ID: <201531.patch.0c1097044d53@nixpkgs.nixlore.dev>
In-Reply-To: <201531@nixpkgs.nixlore.dev>
References: <201531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201531/commits/0c1097044d535f02f2bf4f8b792c05e025f9512f
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/atlas/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/database/atlas/default.nix

diff --git a/pkgs/development/tools/database/atlas/default.nix b/pkgs/development/tools/database/atlas/default.nix
new file mode 100644
index 000000000000..f0837b20d395
--- /dev/null
+++ b/pkgs/development/tools/database/atlas/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+}:
+
+buildGoModule rec {
+  pname = "atlas";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "ariga";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-4IDVsy4CseIiORaC8O72mcHp4w1YHUZfe0xoaxHRQTs=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-7+AVDNzydyFO+RmQfybpG6RSU+4qrf/1IEYOSWRBl7Y=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X ariga.io/atlas/cmd/atlas/internal/cmdapi.version=v${version}"
+  ];
+
+  # subPackages = [ "cmd/atlas"] does not work
+  modRoot = "cmd/atlas";
+
+  nativeCheckInputs = [ git ];
+
+  meta = with lib; {
+    description = "An open source tool that helps developers manage their database schemas by applying modern DevOps principles";
+    homepage = "https://atlasgo.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc052e938a44..039bc7910343 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23485,6 +23485,8 @@ with pkgs;
 
   asterisk-module-sccp = callPackage ../servers/asterisk/sccp { };
 
+  atlas = callPackage ../development/tools/database/atlas { };
+
   sabnzbd = callPackage ../servers/sabnzbd { };
 
   baserow = callPackage ../servers/baserow { };
