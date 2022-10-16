From: "rwxd" <rwxd@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerlab: init at version 0.32.1
Date: Sun, 16 Oct 2022 14:45:49 +0000
Message-ID: <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
In-Reply-To: <196282@nixpkgs.nixlore.dev>
References: <196282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196282/commits/f2056c3861b7c0287c55f805ce1f3541e76c0519
X-GitHub-Login: rwxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../virtualization/containerlab/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/virtualization/containerlab/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f2dc80c72812..e038b292f215 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15642,4 +15642,10 @@
     githubId = 5228243;
     name = "waelwindows";
   };
+  rwxd = {
+    name = "rwxd";
+    email = "rwxd@pm.me";
+    github = "rwxd";
+    githubId = 40308458;
+  };
 }
diff --git a/pkgs/tools/virtualization/containerlab/default.nix b/pkgs/tools/virtualization/containerlab/default.nix
new file mode 100644
index 000000000000..43d201c10fb3
--- /dev/null
+++ b/pkgs/tools/virtualization/containerlab/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "containerlab";
+  version = "0.32.1";
+
+  src = fetchFromGitHub {
+    owner = "srl-labs";
+    repo = "containerlab";
+    rev = "007da91652ca309d90ca557ebaaf49baab7bc413";
+    sha256 = "sha256-4phBYr2gRROpvp13G3zI8Ma7nSD9usF/UcttUJJoGI4=";
+  };
+
+  vendorSha256 = "sha256-DfjhFznWlfT/IZwq+XLP6b6Zb0fv4hZgvdgCKggFUnc=";
+  subPackages = [ "." ];
+
+  preBuild = ''
+    sed -i -E 's|(version\s+\=\ )\"\0.0.0\"|\1"${version}"|g' cmd/version.go
+    sed -i -E 's|(commit\s+\=\ )\"none\"|\1"v${version}"|g' cmd/version.go
+  '';
+
+  meta = with lib; {
+    description = "containerlab enables container-based networking labs";
+    homepage = "https://github.com/srl-labs/containerlab";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ rwxd ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b47d58b91d2b..e3c915bc15e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37660,4 +37660,6 @@ with pkgs;
   aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
 
   widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
+
+  containerlab = callPackage ../tools/virtualization/containerlab { };
 }
