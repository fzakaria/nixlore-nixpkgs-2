From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kroki-cli: init at 0.5.0
Date: Sun, 05 Feb 2023 02:01:07 +0000
Message-ID: <214658.patch.559e2bc65b60@nixpkgs.nixlore.dev>
In-Reply-To: <214658@nixpkgs.nixlore.dev>
References: <214658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214658/commits/559e2bc65b6018e4cd01d1cbc9c5f8f27b19b215
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/kroki-cli/default.nix | 57 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/text/kroki-cli/default.nix

diff --git a/pkgs/tools/text/kroki-cli/default.nix b/pkgs/tools/text/kroki-cli/default.nix
new file mode 100644
index 000000000000..0da3a9d0119a
--- /dev/null
+++ b/pkgs/tools/text/kroki-cli/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "kroki-cli";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "yuzutech";
+    repo = "kroki-cli";
+    rev = "v${version}";
+    hash = "sha256-nvmfuG+i1vw2SZIb1g5mS48uZKnjUgKSN/hip5nY2ig=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short HEAD > $out/COMMIT
+      # in format of 0000-00-00T00:00:00Z
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  vendorHash = "sha256-HqiNdNpNuFBfwmp2s0gsa2YVf3o0O2ILMQWfKf1Mfaw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # ldflags based on metadata from git and source
+  preBuild = ''
+    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd kroki \
+      --bash <($out/bin/kroki completion bash) \
+      --fish <($out/bin/kroki completion fish) \
+      --zsh <($out/bin/kroki completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "A Kroki CLI";
+    homepage = "https://github.com/yuzutech/kroki-cli";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ blaggacao ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6bd0e392d23..b4b0d97de678 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17972,6 +17972,8 @@ with pkgs;
 
   krankerl = callPackage ../development/tools/krankerl { };
 
+  kroki-cli = callPackage ../tools/text/kroki-cli { };
+
   krew = callPackage ../development/tools/krew { };
 
   kube-bench = callPackage ../tools/security/kube-bench { };
