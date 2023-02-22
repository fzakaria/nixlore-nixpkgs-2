From: "Mrityunjay Saxena" <mrityunjaysaxena1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teller: init at 1.5.6
Date: Wed, 22 Feb 2023 10:00:06 +0000
Message-ID: <217653.patch.3174a3f7160d@nixpkgs.nixlore.dev>
In-Reply-To: <217653@nixpkgs.nixlore.dev>
References: <217653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217653/commits/3174a3f7160d55584ab72bd8fcfe1247f29f046e
X-GitHub-Login: mrityunjaygr8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

teller added to all-packages
---
 pkgs/development/tools/teller/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/tools/teller/default.nix

diff --git a/pkgs/development/tools/teller/default.nix b/pkgs/development/tools/teller/default.nix
new file mode 100644
index 000000000000..2601ba4cfac2
--- /dev/null
+++ b/pkgs/development/tools/teller/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "teller";
+  version = "1.5.6";
+
+  src = fetchFromGitHub {
+    owner = "tellerops";
+    repo = "teller";
+    rev = "v${version}";
+    sha256 = "sha256-vgrfWKKXf4C4qkbGiB3ndtJy1VyTx2NJs2QiOSFFZkE=";
+  };
+
+  # The package includes vendor folder
+  vendorSha256 = null;
+
+  tags = ["heroku" "go" "golang" "aws" "vault" "secret-management" "secrets" "hashicorp" "gce" "cyberark" "conjur"];
+
+  buildPhase = ''
+    mkdir -p $out/bin
+    go build -ldflags "-s -w -X main.version=${version} -X main.commit=0000000000000000000000000000000000000000 -X main.date=1970-01-01" -o $out/bin
+  '';
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/tellerops/teller";
+    description = "Cloud native secrets management for developers - never leave your command line for secrets. ";
+    maintainers = with maintainers; [ mrityunjaygr8 ];
+    license = licenses.asl20;
+    mainProgram = "teller";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4aad7709039..a856db168c26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26768,6 +26768,8 @@ with pkgs;
 
   teck-udev-rules = callPackage ../os-specific/linux/teck-udev-rules { };
 
+  teller = callPackage ../development/tools/teller { };
+
   tiptop = callPackage ../os-specific/linux/tiptop { };
 
   tpacpi-bat = callPackage ../os-specific/linux/tpacpi-bat { };
