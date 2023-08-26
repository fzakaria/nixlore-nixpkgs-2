From: =?utf-8?q?Stephan_He=C3=9Felmann?= <shesselm@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccoctl: init at 4.13.0
Date: Sat, 26 Aug 2023 02:22:33 +0000
Message-ID: <251499.patch.8da6d7d7647e@nixpkgs.nixlore.dev>
In-Reply-To: <251499@nixpkgs.nixlore.dev>
References: <251499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251499/commits/8da6d7d7647ee204ae878c4b20275752433e2deb
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/ccoctl/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/ccoctl/default.nix

diff --git a/pkgs/applications/networking/cluster/ccoctl/default.nix b/pkgs/applications/networking/cluster/ccoctl/default.nix
new file mode 100644
index 0000000000000..a8234d9c9eedf
--- /dev/null
+++ b/pkgs/applications/networking/cluster/ccoctl/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+buildGoModule {
+  pname = "ccoctl";
+  version = "4.13.0";
+
+  # When updating, pin `rev` to latest commit in the `4.x` release branch.
+  src = fetchFromGitHub {
+    owner = "openshift";
+    repo = "cloud-credential-operator";
+    rev = "0621fcaf818f57ab05602259c1eb14db07b68dce";
+    hash = "sha256-zWOIRfltCOvkYpk9flvS7pBtfeLhBGwAJNe6WfrEd9c=";
+  };
+
+  # Dependencies are vendored in the repository.
+  vendorHash = null;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cmd/ccoctl" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd ccoctl \
+      --bash <($out/bin/ccoctl completion bash) \
+      --fish <($out/bin/ccoctl completion fish) \
+      --zsh <($out/bin/ccoctl completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Manage cloud provider credentials as Kubernetes CRDs";
+    homepage = "https://github.com/openshift/cloud-credential-operator";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ stehessel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e451ba0c98d8..3612049bb6460 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30918,6 +30918,8 @@ with pkgs;
 
   cbc = callPackage ../applications/science/math/cbc { };
 
+  ccoctl = callPackage ../applications/networking/cluster/ccoctl { };
+
   cddiscid = callPackage ../applications/audio/cd-discid {
     inherit (darwin) IOKit;
   };
