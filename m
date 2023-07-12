From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geniveev: init at 0.1.0
Date: Wed, 12 Jul 2023 02:43:59 +0000
Message-ID: <242974.patch.a00d00b2d23c@nixpkgs.nixlore.dev>
In-Reply-To: <242974@nixpkgs.nixlore.dev>
References: <242974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242974/commits/a00d00b2d23cf747673f548a101643dcee1a9dac
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/geniveev/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/geniveev/default.nix

diff --git a/pkgs/development/tools/geniveev/default.nix b/pkgs/development/tools/geniveev/default.nix
new file mode 100644
index 000000000000..ccfb758323a5
--- /dev/null
+++ b/pkgs/development/tools/geniveev/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "geniveev";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "svrana";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-y9vIXkah2+Wt28qTjAQaHDea9EB2IDiLuK3URnA2NbM=";
+  };
+
+  vendorHash = "sha256-T+b09q6WOTXdYPnmHxCG9ps2lsQyttk4t7KYTZpsQdI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "An easy to use, language-agnostic code generation tool, powered by Go templates and an intuitive CLI.";
+    homepage = "https://github.com/svrana/geniveev";
+    license = licenses.mit;
+    maintainers = with maintainers; [ svrana ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 862c6bca7e3e..6856933ce0c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8089,6 +8089,8 @@ with pkgs;
 
   genimage = callPackage ../tools/filesystems/genimage { };
 
+  geniveev = callPackage ../development/tools/geniveev { };
+
   genmap = callPackage ../applications/science/biology/genmap { };
 
   geonkick = callPackage ../applications/audio/geonkick { };
