From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rekor-cli: init at 0.1.1
Date: Sat, 27 Mar 2021 16:24:18 +0000
Message-ID: <117805.patch.727fa99a646e@nixpkgs.nixlore.dev>
In-Reply-To: <117805@nixpkgs.nixlore.dev>
References: <117805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117805/commits/727fa99a646ea9918c3db5e99857eee8b2d8a97c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rekor/default.nix | 31 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/security/rekor/default.nix

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
new file mode 100644
index 000000000000..a1470e780589
--- /dev/null
+++ b/pkgs/tools/security/rekor/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "rekor-cli";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "sigstore";
+    repo = "rekor";
+    rev = "v${version}";
+    sha256 = "1hvkfvc747g5r4h8vb1d8ikqxmlyxsycnlh78agmmjpxlasspmbk";
+  };
+
+  vendorSha256 = "0vdir9ia3hv27rkm6jnvhsfc3mxw36xfvwqnfd34rgzmzcfxlrbv";
+
+  subPackages = [ "cmd/cli" ];
+
+  # Will not be needed with the next version as the package as been renamed upstream
+  postInstall = ''
+    if [ -f "$out/bin/cli" ]; then
+      mv "$out/bin/cli" "$out/bin/rekor-client"
+    fi
+  '';
+
+  meta = with lib; {
+    description = "CLI client for Sigstore, the Signature Transparency Log";
+    homepage = "https://github.com/sigstore/rekor";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lesuisse ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e71c6a7d3a2c..ac0083ceac1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7679,6 +7679,8 @@ in
 
   retext = libsForQt5.callPackage ../applications/editors/retext { };
 
+  rekor-cli = callPackage ../tools/security/rekor { };
+
   richgo = callPackage ../development/tools/richgo {  };
 
   rs = callPackage ../tools/text/rs { };
