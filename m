From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: init at 2.7.0
Date: Fri, 10 Feb 2023 03:18:45 +0000
Message-ID: <215624.patch.d5335155887f@nixpkgs.nixlore.dev>
In-Reply-To: <215624@nixpkgs.nixlore.dev>
References: <215624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215624/commits/d5335155887fc5a098d63f602e4fccea02efb0e6
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/muffet/default.nix | 26 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/networking/muffet/default.nix

diff --git a/pkgs/tools/networking/muffet/default.nix b/pkgs/tools/networking/muffet/default.nix
new file mode 100644
index 000000000000..71c32ae7ad7d
--- /dev/null
+++ b/pkgs/tools/networking/muffet/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "muffet";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "raviqqe";
+    repo = "muffet";
+    rev = "v${version}";
+    hash = "sha256-Kk0HRs4mzpEI9URFIegAVWejBZLGWW08vdsjw9ZHLxU=";
+  };
+
+  vendorHash = "sha256-auTDSL3J+LuW6M5LRAWJCvL1xAiyqluPt6EQpFztYpA=";
+
+  meta = with lib; {
+    description = "A website link checker which scrapes and inspects all pages in a website recursively";
+    homepage = "https://github.com/raviqqe/muffet";
+    changelog = "https://github.com/raviqqe/muffet/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 345252b22a5a..8fc9217be5c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9892,6 +9892,8 @@ with pkgs;
 
   mubeng = callPackage ../tools/networking/mubeng { };
 
+  muffet = callPackage ../tools/networking/muffet { };
+
   multipass = libsForQt5.callPackage ../tools/virtualization/multipass { };
 
   multitime = callPackage ../tools/misc/multitime { };
