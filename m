From: "Daniyal Suri" <daniyal.suri@gomotive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] okta-aws-cli: init at version 1.0.1
Date: Mon, 15 May 2023 21:42:54 +0000
Message-ID: <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
In-Reply-To: <232097@nixpkgs.nixlore.dev>
References: <232097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232097/commits/5439fa8e440044788219bfbd904c571812680a9b
X-GitHub-Login: daniyalsuri6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/okta-aws-cli/default.nix | 26 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/admin/okta-aws-cli/default.nix

diff --git a/pkgs/tools/admin/okta-aws-cli/default.nix b/pkgs/tools/admin/okta-aws-cli/default.nix
new file mode 100644
index 000000000000..7906837fe059
--- /dev/null
+++ b/pkgs/tools/admin/okta-aws-cli/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "okta-aws-cli";
+  version = "1.0.1";
+
+  subPackages = [ "cmd/okta-aws-cli" ];
+
+  src = fetchFromGitHub {
+    owner  = "okta";
+    repo   = "okta-aws-cli";
+    rev    = "v${version}";
+    sha256 = "1qlc04fydcqnifbhrzdw63wq3ndzsyzp4s1bdvfhvizbhdi03mpp";
+  };
+
+  vendorSha256 = "1gzaadpf9zrci7yv88f434mvc7gralb7dj6wl6r4vsv3qk291680";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "A CLI for having Okta as the IdP for AWS CLI operations";
+    homepage = "https://github.com/okta/okta-aws-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ daniyalsuri6 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8eea39db3800..0523ebdd703e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2934,6 +2934,8 @@ with pkgs;
 
   awscli2 = callPackage ../tools/admin/awscli2 { };
 
+  okta-aws-cli = callPackage ../tools/admin/okta-aws-cli { };
+
   awsebcli = callPackage ../tools/virtualization/awsebcli { };
 
   awslimitchecker = callPackage ../tools/admin/awslimitchecker { };
