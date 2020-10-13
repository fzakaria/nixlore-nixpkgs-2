From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trivy: only build cmd/trivy
Date: Tue, 13 Oct 2020 14:30:55 +0000
Message-ID: <100421.patch.96006098ef13@nixpkgs.nixlore.dev>
In-Reply-To: <100421@nixpkgs.nixlore.dev>
References: <100421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100421/commits/96006098ef13da65f7f47ac44ed774bc5b0854e5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was also building misc/eol which is unneeded.
---
 pkgs/tools/admin/trivy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
index 80920c56bbec..7cef5eaf60c5 100644
--- a/pkgs/tools/admin/trivy/default.nix
+++ b/pkgs/tools/admin/trivy/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "1jmmx83c0qbqyppx0w8d9djz2j2i7dgibq9lb3vhdz78wc40zywy";
 
+  subPackages = [ "cmd/trivy" ];
+
   buildFlagsArray = [
     "-ldflags="
     "-s"
