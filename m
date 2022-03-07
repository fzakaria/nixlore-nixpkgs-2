From: "Maxime VISONNEAU" <maxime.visonneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s5: init at 0.1.12
Date: Mon, 07 Mar 2022 11:19:31 +0000
Message-ID: <163136.patch.d06ff9a1e11a@nixpkgs.nixlore.dev>
In-Reply-To: <163136@nixpkgs.nixlore.dev>
References: <163136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163136/commits/d06ff9a1e11a8260d197484d235d7bd6ff29c61e
X-GitHub-Login: mvisonneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maxime VISONNEAU <maxime.visonneau@gmail.com>
---
 pkgs/tools/security/s5/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/security/s5/default.nix

diff --git a/pkgs/tools/security/s5/default.nix b/pkgs/tools/security/s5/default.nix
new file mode 100644
index 000000000000..e7c2c2ebf59c
--- /dev/null
+++ b/pkgs/tools/security/s5/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "s5";
+  version = "0.1.12";
+
+  src = fetchFromGitHub {
+    owner = "mvisonneau";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "003l4v7d671rvw7q32fxhxv3qazw6v8v9ch7hmyy9lvwkc7x6dlm";
+  };
+
+  subPackages = [ "cmd/${pname}" ];
+
+  ldflags = [
+    "-X main.version=v${version}"
+  ];
+
+  vendorSha256 = "TrCIUeY0B+BsWNaUkDTEgrEaWfJKnID2mafj3ink+i8=";
+  doCheck = true;
+
+  meta = with lib; {
+    description = "cipher/decipher text within a file";
+    homepage = "https://github.com/mvisonneau/s5";
+    license = licenses.asl20;
+    platforms = platforms.unix ++ platforms.darwin;
+    maintainers = with maintainers; [ mvisonneau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 967ff3a77101..068a5dcf9067 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9615,6 +9615,8 @@ with pkgs;
 
   s4cmd = callPackage ../tools/networking/s4cmd { };
 
+  s5 = callPackage ../tools/security/s5 { };
+
   s5cmd = callPackage ../tools/networking/s5cmd { };
 
   s3gof3r = callPackage ../tools/networking/s3gof3r { };
