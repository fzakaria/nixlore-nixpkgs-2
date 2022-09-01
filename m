From: "Sebastian Blunt" <nix@sebastianblunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyberchef: init at 9.46.0
Date: Thu, 01 Sep 2022 10:18:55 +0000
Message-ID: <189242.patch.25472770d03a@nixpkgs.nixlore.dev>
In-Reply-To: <189242@nixpkgs.nixlore.dev>
References: <189242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189242/commits/25472770d03a53687de54c58f97794e21bd6560c
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyberchef/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/cyberchef/default.nix

diff --git a/pkgs/tools/misc/cyberchef/default.nix b/pkgs/tools/misc/cyberchef/default.nix
new file mode 100644
index 000000000000..bc7976497299
--- /dev/null
+++ b/pkgs/tools/misc/cyberchef/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchzip, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "cyberchef";
+  version = "9.46.0";
+
+  src = fetchzip {
+    url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_v${version}.zip";
+    sha256 = "sha256-4IqXp7fYgXwIuciUklrQoRD2XagatdhQ3l6ghjgTCR8=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    mkdir -p "$out/share/cyberchef"
+    mv "CyberChef_v${version}.html" index.html
+    mv * "$out/share/cyberchef"
+  '';
+
+  meta = with lib; {
+    description = "The Cyber Swiss Army Knife for encryption, encoding, compression and data analysis.";
+    homepage = "https://gchq.github.io/CyberChef";
+    maintainers = with maintainers; [ sebastianblunt ];
+    license = licenses.asl20;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0106424aa8eb..6b16e75911ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2177,6 +2177,8 @@ with pkgs;
 
   crystfel-headless = callPackage ../applications/science/physics/crystfel { withGui = false; };
 
+  cyberchef = callPackage ../tools/misc/cyberchef { };
+
   cw = callPackage ../tools/admin/cw { };
 
   ec2-api-tools = callPackage ../tools/virtualization/ec2-api-tools { };
