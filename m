From: "jschaul" <jschaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm-mapkubeapis: init at 0.1.0
Date: Tue, 21 Feb 2023 17:53:36 +0000
Message-ID: <217530.patch.b73f7b029fcb@nixpkgs.nixlore.dev>
In-Reply-To: <217530@nixpkgs.nixlore.dev>
References: <217530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217530/commits/b73f7b029fcb4f351724c1af774b6d33f2cc1c43
X-GitHub-Login: jschaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/helm/plugins/default.nix          |  2 +
 .../cluster/helm/plugins/helm-mapkubeapis.nix | 37 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix

diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index 16fceff4ee1a..40572d6a5e5e 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -12,4 +12,6 @@
 
   helm-secrets = callPackage ./helm-secrets.nix { };
 
+  helm-mapkubeapis = callPackage ./helm-mapkubeapis.nix { };
+
 }
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix
new file mode 100644
index 000000000000..961cc1ded6b9
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix
@@ -0,0 +1,37 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "helm-mapkubeapis";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "helm";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-OIom+fMjLkbYXbxCsISuihdr3CWjUnkucTnDfoix9B0=";
+  };
+
+  vendorHash = "sha256-jqVzBRlGFhDHaiSF9AArJdt4KRCiUqUuo0CnJUTbSfE=";
+
+  # NOTE: Remove the install and upgrade hooks.
+  postPatch = ''
+    sed -i '/^hooks:/,+2 d' plugin.yaml
+  '';
+
+  checkPhase = ''
+  '';
+
+  postInstall = ''
+    install -dm755 $out/${pname}
+    mv $out/bin $out/${pname}/
+    install -m644 -Dt $out/${pname}/config/ config/Map.yaml
+    install -m644 -Dt $out/${pname} plugin.yaml
+  '';
+
+  meta = with lib; {
+    description = "A Helm plugin to map helm release deprecated Kubernetes APIs in-place";
+    homepage = "https://github.com/helm/helm-mapkubeapis";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ flokli ];
+  };
+}
