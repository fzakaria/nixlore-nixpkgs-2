From: "David Birks" <david@birks.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copilot-cli: init at 0.6.0
Date: Tue, 10 Nov 2020 01:32:50 +0000
Message-ID: <103255.patch.e585c96ee548@nixpkgs.nixlore.dev>
In-Reply-To: <103255@nixpkgs.nixlore.dev>
References: <103255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103255/commits/e585c96ee5482cbbc74a193794ec4e629ec15e89
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/copilot-cli/default.nix | 37 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/admin/copilot-cli/default.nix

diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
new file mode 100644
index 000000000000..0ad77a9176ba
--- /dev/null
+++ b/pkgs/tools/admin/copilot-cli/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "copilot-cli";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "copilot-cli";
+    rev = "v${version}";
+    sha256 = "1r84sim4fy58sdkpi47a8k7zx9ybxi84bdsa0kdb60ir4dig2ga6";
+  };
+
+  vendorSha256 = "1px4z747bnv1igxq6y4hvnfnn9y3r6hnb0q2sfk21mg8w0aj249c";
+
+  buildPhase = ''
+    make VERSION=${src.rev} compile-local
+  '';
+
+  installPhase = ''
+    install -Dm 555 ./bin/local/copilot $out/bin/copilot
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    $out/bin/copilot completion bash > copilot.bash
+    $out/bin/copilot completion zsh > copilot.zsh
+    installShellCompletion copilot.{bash,zsh}
+  '';
+
+  meta = with lib; {
+    description = "A CLI for deploying containerized applications on Amazon ECS and AWS Fargate";
+    homepage = "https://aws.github.io/copilot-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dbirks ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5a4230f1337..90ab72101aa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1819,6 +1819,8 @@ in
 
   compsize = callPackage ../os-specific/linux/compsize { };
 
+  copilot-cli = callPackage ../tools/admin/copilot-cli { };
+
   cot = with python3Packages; toPythonApplication cot;
 
   coturn = callPackage ../servers/coturn { };
