From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astronomer: init at 1.1.3
Date: Fri, 18 Aug 2023 18:48:10 +0000
Message-ID: <250007.patch.4537644d7048@nixpkgs.nixlore.dev>
In-Reply-To: <250007@nixpkgs.nixlore.dev>
References: <250007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250007/commits/4537644d70488ccbe0744146eab6f27e28f52c24
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Ullaakut/astronomer
---
 pkgs/tools/misc/astronomer/default.nix | 29 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/astronomer/default.nix

diff --git a/pkgs/tools/misc/astronomer/default.nix b/pkgs/tools/misc/astronomer/default.nix
new file mode 100644
index 000000000000..fb10f428967b
--- /dev/null
+++ b/pkgs/tools/misc/astronomer/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "astronomer";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "Ullaakut";
+    repo = "astronomer";
+    rev = "v${version}";
+    hash = "sha256-4hUfJI2BRZl3Trk8F2qLZAyA57kq0oW9/e13atj/BVg=";
+  };
+
+  vendorHash = "sha256-EOtpZPIrAVMPIZGnkZoNs7ovaR7Ts3dJsFLXClIoNVI=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "A tool to detect illegitimate stars from bot accounts on GitHub projects";
+    homepage = "https://github.com/Ullaakut/astronomer";
+    changelog = "https://github.com/Ullaakut/astronomer/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "astronomer";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c96f5270196..7a557a20cfb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -276,6 +276,8 @@ with pkgs;
 
   astrolog = callPackage ../applications/science/astronomy/astrolog { };
 
+  astronomer = callPackage ../tools/misc/astronomer { };
+
   atkinson-hyperlegible = callPackage ../data/fonts/atkinson-hyperlegible { };
 
   _0x =  callPackage ../tools/misc/0x { };
