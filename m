From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stripe-cli: init at 1.5.3
Date: Sat, 17 Oct 2020 15:36:48 +0000
Message-ID: <100838.patch.0e8198502f7d@nixpkgs.nixlore.dev>
In-Reply-To: <100838@nixpkgs.nixlore.dev>
References: <100838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100838/commits/0e8198502f7d0d753925e9271a7aa53553e9f236
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/stripe-cli/default.nix | 26 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/admin/stripe-cli/default.nix

diff --git a/pkgs/tools/admin/stripe-cli/default.nix b/pkgs/tools/admin/stripe-cli/default.nix
new file mode 100644
index 000000000000..3ceb0e8509c5
--- /dev/null
+++ b/pkgs/tools/admin/stripe-cli/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "stripe-cli";
+  version = "1.5.3";
+
+  src = fetchFromGitHub {
+    owner = "stripe";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0anrn7dkxgbzilh45gyqrp2930bkg3g3diarb50qp0rlim302sgy";
+  };
+
+  vendorSha256 = "05cyn9cgmijj6dl075slwm5qc6fj6m5sm414wqm50xz2fjs0400r";
+
+  subPackages = [
+    "cmd/stripe"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://stripe.com/docs/stripe-cli";
+    description = "A command-line tool for Stripe";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ RaghavSood ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a15e49b650b..066a5cf6be24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2414,6 +2414,8 @@ in
 
   string-machine = callPackage ../applications/audio/string-machine { };
 
+  stripe-cli = callPackage ../tools/admin/stripe-cli { };
+
   bash-supergenpass = callPackage ../tools/security/bash-supergenpass { };
 
   swappy = callPackage ../applications/misc/swappy { gtk = gtk3; };
