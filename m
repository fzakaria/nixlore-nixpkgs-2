From: =?utf-8?q?Fabian_Deifu=C3=9F?= <deifussfabian@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otc-auth: init at 2.0.3
Date: Thu, 24 Aug 2023 09:11:04 +0000
Message-ID: <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
In-Reply-To: <251125@nixpkgs.nixlore.dev>
References: <251125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251125/commits/7baec19b10daae1d840b40611aec61c4abb3ecef
X-GitHub-Login: fabius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/otc-auth/default.nix | 31 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/admin/otc-auth/default.nix

diff --git a/pkgs/tools/admin/otc-auth/default.nix b/pkgs/tools/admin/otc-auth/default.nix
new file mode 100644
index 0000000000000..8165432613e9f
--- /dev/null
+++ b/pkgs/tools/admin/otc-auth/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "otc-auth";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "iits-consulting";
+    repo = "otc-auth";
+    hash = "sha256-dKBsceTv4SW3YWuVtC7U4u0IY9VZOrJ+QM5Jq+DW4Hw=";
+  };
+  vendorHash = "sha256-J2Xo5HCycc0FU5nMfa9eDwtL94fF4/4x4xxR+Fonk/E=";
+  HOME = "/tmp";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    installShellCompletion --cmd otc-auth \
+        --bash <($out/bin/otc-auth completion bash) \
+        --fish <($out/bin/otc-auth completion fish) \
+        --zsh <($out/bin/otc-auth completion zsh)
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/iits-consulting/otc-auth";
+    description = "Open Source CLI for the Open Telekom Cloud written in go.";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fabius ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6f0e0687d20f..679a008141b73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11620,6 +11620,8 @@ with pkgs;
 
   ostree-rs-ext = callPackage ../tools/misc/ostree-rs-ext { };
 
+  otc-auth = callPackage ../tools/admin/otc-auth { };
+
   otel-cli = callPackage ../tools/misc/otel-cli { };
 
   otfcc = callPackage ../tools/misc/otfcc { };
