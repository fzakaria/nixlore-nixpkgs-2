From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rke: exclude codegen binary
Date: Wed, 30 Nov 2022 04:54:18 +0000
Message-ID: <203712.patch.1beb3948ae2b@nixpkgs.nixlore.dev>
In-Reply-To: <203712@nixpkgs.nixlore.dev>
References: <203712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203712/commits/1beb3948ae2b8637e2faa0289aa5337f4a1a00ba
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/rke/default.nix b/pkgs/applications/networking/cluster/rke/default.nix
index f21db14ed626..0d76b62a8e18 100644
--- a/pkgs/applications/networking/cluster/rke/default.nix
+++ b/pkgs/applications/networking/cluster/rke/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-zV1lrJhzrUAcEk6jYLCFrHcYw3CZart46qXErCTjZyQ=";
 
+  subPackages = [ "." ];
+
   ldflags = [ "-s" "-w" "-X=main.VERSION=v${version}" ];
 
   meta = with lib; {
