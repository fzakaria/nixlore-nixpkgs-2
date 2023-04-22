From: "Ernest Rekel" <ernest.rekel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-unittest: init at 0.3.2
Date: Sat, 22 Apr 2023 19:15:23 +0000
Message-ID: <227672.patch.fd87a3b66532@nixpkgs.nixlore.dev>
In-Reply-To: <227672@nixpkgs.nixlore.dev>
References: <227672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227672/commits/fd87a3b66532c08767a7e9381903468727f31030
X-GitHub-Login: ernestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../cluster/helm/plugins/default.nix          |  2 +
 .../cluster/helm/plugins/helm-unittest.nix    | 41 +++++++++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 712d6d2d2bf8..a8a33437c54b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4701,6 +4701,11 @@
     github = "ErinvanderVeen";
     githubId = 10973664;
   };
+  ernestre = {
+    github = "ernestre";
+    githubId = 6313452;
+    name = "Ernest Rekel";
+  };
   erosennin = {
     email = "ag@sologoc.com";
     github = "erosennin";
diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index 16fceff4ee1a..1a6aa12a91e5 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -12,4 +12,6 @@
 
   helm-secrets = callPackage ./helm-secrets.nix { };
 
+  helm-unittest = callPackage ./helm-unittest.nix { };
+
 }
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
new file mode 100644
index 000000000000..76367b71f726
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "helm-unittest";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "helm-unittest";
+    repo = "helm-unittest";
+    rev = "v${version}";
+    hash = "sha256-zm0BFedadP+5AaPVijSJKxC8g9zoXzi+f+dG9cxTBpo=";
+  };
+
+  vendorSha256 = "sha256-MrDqk2XGjbUw0xRMZmLnCkoQTVHvVwUgZfKoohie9BQ=";
+
+  subPackage = [ "cmd/${pname}" ];
+
+  # Remove hooks.
+  postPatch = ''
+    sed -e '/^hooks:/,+2 d' -i plugin.yaml
+  '';
+
+  CGO_ENABLED = 0;
+
+  ldflags = [ "-X main.version=${version}" "-extldflags '-static'" ];
+
+  postInstall = ''
+    install -Dm644 plugin.yaml $out/${pname}/plugin.yaml
+    mv $out/bin/${pname} $out/${pname}/untt
+  '';
+
+  meta = with lib; {
+    description = "BDD styled unit test framework for Kubernetes Helm charts as a Helm plugin";
+    homepage = "https://github.com/helm-unittest/helm-unittest";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ernestre ];
+  };
+}
