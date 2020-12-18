From: "Marek Mahut" <marek.mahut@fivebinaries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform-providers.checkly: init at 0.7.1
Date: Fri, 18 Dec 2020 11:52:36 +0000
Message-ID: <107147.patch.731c516cce56@nixpkgs.nixlore.dev>
In-Reply-To: <107147@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147/commits/731c516cce5679181d2727901cdf38fe5eaf9027
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terraform-providers/checkly/default.nix   | 24 +++++++++++++++++++
 .../cluster/terraform-providers/default.nix   |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix

diff --git a/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix b/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix
new file mode 100644
index 000000000000..6c0f13c4fc63
--- /dev/null
+++ b/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "terraform-provider-checkly";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "checkly";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1wv7zdzzg8cjcz5h8vvnaznnbp8r7kbdc9hj10s8dmnmqkf9rf83";
+  };
+
+  vendorSha256 = "1k4rpin0ijs31hlfcrgyz97yll89ff6lbnkkscyfiw61xcsz6mhm";
+
+  postInstall = "mv $out/bin/terraform-provider-checkly{,_v${version}}";
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/checkly/terraform-provider-checkly";
+    description = "Terraform provider for Checkly";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mmahut ];
+  };
+}
diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index b7b6c8ad73b3..9d9bf8cf1265 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -55,6 +55,7 @@ let
 
     # Packages that don't fit the default model
     ansible = callPackage ./ansible {};
+    checkly = callPackage ./checkly {};
     cloudfoundry = callPackage ./cloudfoundry {};
     elasticsearch = callPackage ./elasticsearch {};
     gandi = callPackage ./gandi {};
