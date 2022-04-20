From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] woodpecker: init at 0.15.1
Date: Wed, 20 Apr 2022 19:04:55 +0000
Message-ID: <169470.patch.add56156691c@nixpkgs.nixlore.dev>
In-Reply-To: <169470@nixpkgs.nixlore.dev>
References: <169470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169470/commits/add56156691c91cdc4a22c9f2316d482777f85f5
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../woodpecker-cli/default.nix                | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix

diff --git a/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
new file mode 100644
index 000000000000..24b2e8e376b8
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
@@ -0,0 +1,34 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  version = "0.15.1";
+  pname = "woodpecker-cli";
+  revision = "v${version}";
+
+  vendorSha256 = null;
+
+  doCheck = true;
+
+  src = fetchFromGitHub {
+    owner = "woodpecker-ci";
+    repo = "woodpecker";
+    rev = revision;
+    sha256 = "sha256-ilywzKczcER7kO19X6vhn28HieeT7ZTSsoKyu802bS0=";
+  };
+
+  buildPhase = ''
+    make build-cli
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv dist/woodpecker-cli $out/bin
+  '';
+
+  meta = with lib; {
+    mainProgram = "woodpecker";
+    maintainers = with maintainers; [ heph2 ];
+    license = licenses.asl20;
+    description = "Command line client for the Woodpecker continuous integration server";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d8bdc26d90d..a78ecb7a8563 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11281,6 +11281,8 @@ with pkgs;
 
   woof = callPackage ../tools/misc/woof { };
 
+  woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker-cli { };
+
   wootility = callPackage ../tools/misc/wootility {
     inherit (xorg) libxkbfile;
   };
