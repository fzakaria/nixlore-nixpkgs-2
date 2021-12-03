From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k9s: fix for sandbox mode
Date: Fri, 03 Dec 2021 13:07:36 +0000
Message-ID: <148433.patch.974271a5e62a@nixpkgs.nixlore.dev>
In-Reply-To: <148433@nixpkgs.nixlore.dev>
References: <148433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148433/commits/974271a5e62ad4bb6cbadfcb193e9ed9c830eac8
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k9s/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
index e759fa5ec37c..ce3d24facbd8 100644
--- a/pkgs/applications/networking/cluster/k9s/default.nix
+++ b/pkgs/applications/networking/cluster/k9s/default.nix
@@ -19,6 +19,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-v4cd+f2GSE2ad0wWrW9x6/U6RREhFV83wVNFUMfWaA4=";
 
+  preCheck = "export HOME=$(mktemp -d)";
+
   doCheck = true;
 
   meta = with lib; {
