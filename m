From: "Changsheng Wu" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
Date: Sun, 25 Jun 2023 22:08:54 +0000
Message-ID: <239838.patch.30dc27d6bc86@nixpkgs.nixlore.dev>
In-Reply-To: <239838@nixpkgs.nixlore.dev>
References: <239838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239838/commits/30dc27d6bc8691be30fbb66702fd7f4e69fa28c2
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eric Bailey <yurrriq@users.noreply.github.com>
---
 .../applications/networking/cluster/helm/plugins/helm-s3.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
index 92c91e1ff50d..79daed87e756 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
@@ -18,6 +18,11 @@ buildGoModule rec {
     sed -i '/^hooks:/,+2 d' plugin.yaml
   '';
 
+  # NOTE: make test-unit, but skip awsutil, which needs internet access
+  checkPhase = ''
+    go test $(go list ./... | grep -vE '(awsutil|e2e)')
+  '';
+
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
   subPackages = [ "cmd/helm-s3" ];
