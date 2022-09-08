From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubespy: fix version command
Date: Thu, 08 Sep 2022 02:47:33 +0000
Message-ID: <190231.patch.49a891ba5901@nixpkgs.nixlore.dev>
In-Reply-To: <190231@nixpkgs.nixlore.dev>
References: <190231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190231/commits/49a891ba59018952aa8236029c4ca6abff8a4fea
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubespy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kubespy/default.nix b/pkgs/applications/networking/cluster/kubespy/default.nix
index 5a9b1c463c4a..b2686649dd9b 100644
--- a/pkgs/applications/networking/cluster/kubespy/default.nix
+++ b/pkgs/applications/networking/cluster/kubespy/default.nix
@@ -15,6 +15,8 @@ buildGoModule rec {
 
   doCheck = false;
 
+  ldflags = [ "-X" "github.com/pulumi/kubespy/version.Version=${version}" ];
+
   # TODO: enable after https://github.com/pulumi/kubespy/issues/72 is addressed.
   # postInstall = ''
   # 	for shell in bash zsh; do
