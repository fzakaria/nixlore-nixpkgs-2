From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testkube: init at 1.10.40
Date: Sun, 26 Feb 2023 16:01:14 +0000
Message-ID: <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
In-Reply-To: <218462@nixpkgs.nixlore.dev>
References: <218462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218462/commits/d6deaa9202b4e489317dd6665f4654c34ee63987
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/testkube/default.nix | 31 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/testkube/default.nix

diff --git a/pkgs/development/tools/testkube/default.nix b/pkgs/development/tools/testkube/default.nix
new file mode 100644
index 000000000000..d6fa4bd0962e
--- /dev/null
+++ b/pkgs/development/tools/testkube/default.nix
@@ -0,0 +1,31 @@
+{ buildGoModule, fetchFromGitHub, lib, stdenv }:
+
+buildGoModule rec {
+  pname = "testkube";
+  version = "1.10.40";
+
+  src = fetchFromGitHub {
+    owner = "kubeshop";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-6U9tbn1hp4OEI5ZNcknXBm64nJtZtC9nuIpsHSl1rQw=";
+  };
+
+  subPackages = [ "cmd/kubectl-testkube/main.go" ];
+
+  vendorSha256 = "sha256-DLh4uKT4/YbA0ZjEZXmryyB5BnlL2XD+8JvHy+Su6pM=";
+
+  ldflags = [ "-s" "-w" ];
+
+  postInstall = ''
+    mv $out/bin/main $out/bin/kubectl-testkube
+  '';
+
+  meta = with lib; {
+    description = "Kubernetes-native testing framework for test execution and orchestration";
+    homepage = "https://testkube.io/";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mausch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f0487330181..06a5e6866c1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1639,6 +1639,8 @@ with pkgs;
 
   termusic = callPackage ../applications/audio/termusic { };
 
+  testkube = callPackage ../development/tools/testkube { };
+
   tfk8s = callPackage ../tools/misc/tfk8s { };
 
   tfplugindocs = callPackage ../development/tools/tfplugindocs { };
