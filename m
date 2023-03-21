From: "Abhishek Sharma" <abhishekbiyala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tfupdate: init at 0.6.7
Date: Tue, 21 Mar 2023 01:09:07 +0000
Message-ID: <222270.patch.2bc8c3668cbb@nixpkgs.nixlore.dev>
In-Reply-To: <222270@nixpkgs.nixlore.dev>
References: <222270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222270/commits/2bc8c3668cbb344956bb8d13b8eba4414c09f08e
X-GitHub-Login: abhishekbiyala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/tfupdate/default.nix   | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/tfupdate/default.nix

diff --git a/pkgs/applications/networking/cluster/tfupdate/default.nix b/pkgs/applications/networking/cluster/tfupdate/default.nix
new file mode 100644
index 000000000000..3a701d47f48c
--- /dev/null
+++ b/pkgs/applications/networking/cluster/tfupdate/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+buildGoModule rec {
+  pname = "tfupdate";
+  version = "0.6.7";
+
+  src = fetchFromGitHub {
+    owner = "minamijoyo";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-zDrmzubk5ScqZapp58U8NsyKl9yZ48VtWafamDdlWK0=";
+  };
+
+  vendorSha256 = "sha256-nhAeN/UXLR0QBb7PT9hdtNSz1whfXxt6SYejpLJbDbk=";
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "A utility to update version constraints in your Terraform configurations";
+    homepage = "https://github.com/minamijoyo/tfupdate/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ abhishekbiyala ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 461bf0846cf6..c8bc7283bcd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38858,6 +38858,8 @@ with pkgs;
 
   tfswitch = callPackage ../applications/networking/cluster/tfswitch { };
 
+  tfupdate = callPackage ../applications/networking/cluster/tfupdate {};
+
   tgswitch = callPackage ../applications/networking/cluster/tgswitch { };
 
   tilt = callPackage ../applications/networking/cluster/tilt { };
