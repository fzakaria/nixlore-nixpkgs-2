From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/50] go-libp2p-daemon: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:43 +0000
Message-ID: <199243.patch.76d46c837b78@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/76d46c837b7818d9f8c6fc507438c22e5b0321a0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/go-libp2p-daemon/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/go-libp2p-daemon/default.nix b/pkgs/servers/go-libp2p-daemon/default.nix
index 995cfe2d26dc..7ef5af7dcfc1 100644
--- a/pkgs/servers/go-libp2p-daemon/default.nix
+++ b/pkgs/servers/go-libp2p-daemon/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, updateGolangSysHook }:
 
 buildGoModule {
   pname = "go-libp2p-daemon";
@@ -11,7 +11,9 @@ buildGoModule {
     sha256 = "1f3gjkmpqngajjpijpjdmkmsjfm9bdgakb5r28fnc6w9dmfyj51x";
   };
 
-  vendorSha256 = "0g25r7wd1hvnwxxq18mpx1r1wig6dnlnvzkpvgw79q6nymxlppmv";
+  nativeBuildInputs = [ updateGolangSysHook ];
+
+  vendorSha256 = "sha256-avbDJb31hDt0XAKOHpL6UZFEeJ5NErCQ6bWamcyuQ3U=";
 
   doCheck = false;
 
