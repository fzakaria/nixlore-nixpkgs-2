From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubespy: install completion files
Date: Thu, 08 Sep 2022 02:47:34 +0000
Message-ID: <190231.patch.87c8afa3b4eb@nixpkgs.nixlore.dev>
In-Reply-To: <190231@nixpkgs.nixlore.dev>
References: <190231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190231/commits/87c8afa3b4ebd856c677074c2e9660a244caebe1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubespy/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubespy/default.nix b/pkgs/applications/networking/cluster/kubespy/default.nix
index b2686649dd9b..0ed978a4a59e 100644
--- a/pkgs/applications/networking/cluster/kubespy/default.nix
+++ b/pkgs/applications/networking/cluster/kubespy/default.nix
@@ -13,17 +13,18 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-HmMh5jrRGs4rtN9GLddS9IwITyvVmOrL5TShhQeyxKU=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   doCheck = false;
 
   ldflags = [ "-X" "github.com/pulumi/kubespy/version.Version=${version}" ];
 
-  # TODO: enable after https://github.com/pulumi/kubespy/issues/72 is addressed.
-  # postInstall = ''
-  # 	for shell in bash zsh; do
-  # 		$out/bin/kubespy completion $shell > kubespy.$shell
-  # 		installShellCompletion kubespy.$shell
-  # 	done
-  # '';
+  postInstall = ''
+    for shell in bash fish zsh; do
+      $out/bin/kubespy completion $shell > kubespy.$shell
+      installShellCompletion kubespy.$shell
+    done
+  '';
 
   meta = with lib; {
     description = "A tool to observe Kubernetes resources in real time";
