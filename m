From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lfs: init at 1.0.0
Date: Sun, 10 Oct 2021 11:37:54 +0000
Message-ID: <141178.patch.438e0d73e2ca@nixpkgs.nixlore.dev>
In-Reply-To: <141178@nixpkgs.nixlore.dev>
References: <141178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141178/commits/438e0d73e2ca61a3e751a768b882664b35cc84b1
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/lfs/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/filesystems/lfs/default.nix

diff --git a/pkgs/tools/filesystems/lfs/default.nix b/pkgs/tools/filesystems/lfs/default.nix
new file mode 100644
index 000000000000..e3cf4a30829b
--- /dev/null
+++ b/pkgs/tools/filesystems/lfs/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, pkgs
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lfs";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Canop";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "Aljel9ZlxoX/kubTrcr5WQjaW3YTZL6W5Gl/hVlkuWQ=";
+  };
+
+  cargoSha256 = "9LOWKBd2pKLBc+VRi87rz5X6WGqD/UcgvhrUmqy3LTQ=";
+
+  meta = with lib; {
+    description = "Get information on your mounted disks";
+    homepage = "https://github.com/Canop/lfs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ koral ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c53485f5dea4..7d4169c652cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6614,6 +6614,8 @@ with pkgs;
     ffmpeg = ffmpeg-full;
   };
 
+  lfs = callPackage ../tools/filesystems/lfs { };
+
   lksctp-tools = callPackage ../os-specific/linux/lksctp-tools { };
 
   lldpd = callPackage ../tools/networking/lldpd { };
