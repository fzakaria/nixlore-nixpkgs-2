From: "Wesley Jr" <dev@wesleyjrz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lukesmithxyz-bible-vul: init at unstable-2022-06-01
Date: Sun, 08 Jan 2023 19:37:12 +0000
Message-ID: <209743.patch.3c8c289673dc@nixpkgs.nixlore.dev>
In-Reply-To: <209743@nixpkgs.nixlore.dev>
References: <209743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209743/commits/3c8c289673dc218a941b433a5b1986bc671234a3
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/lukesmithxyz-bible/vul.nix           | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/lukesmithxyz-bible/vul.nix

diff --git a/pkgs/applications/misc/lukesmithxyz-bible/vul.nix b/pkgs/applications/misc/lukesmithxyz-bible/vul.nix
new file mode 100644
index 000000000000..ff1d3a85069c
--- /dev/null
+++ b/pkgs/applications/misc/lukesmithxyz-bible/vul.nix
@@ -0,0 +1,29 @@
+{ lib
+, gawk
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lukesmithxyz-bible-vul";
+  version = "unstable-2022-06-01";
+
+  src = fetchFromGitHub {
+    owner = "lukesmithxyz";
+    repo = "vul";
+    rev = "97efaedb79c9de62b6a19b04649fd8c00b85973f";
+    hash = "sha256-NwRUx7WVvexrCdPtckq4Szf5ISy7NVBHX8uAsRtbE+0=";
+  };
+
+  buildInputs = [ gawk ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Read the Word of God in Latin Vulgate from your terminal.";
+    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
+    license = licenses.unlicense;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.wesleyjrz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fee406ff8308..7b2165666afc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3351,6 +3351,8 @@ with pkgs;
 
   lukesmithxyz-bible-kjv = callPackage ../applications/misc/lukesmithxyz-bible/kjv.nix { };
 
+  lukesmithxyz-bible-vul = callPackage ../applications/misc/lukesmithxyz-bible/vul.nix { };
+
   luigi = callPackage ../applications/networking/cluster/luigi { };
 
   m-cli = callPackage ../os-specific/darwin/m-cli { };
