From: "efim" <efim.wool@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wireguard-go: enable installCheck
Date: Fri, 13 Aug 2021 12:53:10 +0000
Message-ID: <133763.patch.91acba7324b6@nixpkgs.nixlore.dev>
In-Reply-To: <133763@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763/commits/91acba7324b69d800afc645cef900c01743debc7
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wireguard-go/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
index c3f9e0dab8d7..15db9879fbf6 100644
--- a/pkgs/tools/networking/wireguard-go/default.nix
+++ b/pkgs/tools/networking/wireguard-go/default.nix
@@ -19,6 +19,8 @@ buildGoPackage rec {
     mv $out/bin/wireguard $out/bin/wireguard-go
   '';
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Userspace Go implementation of WireGuard";
     homepage = "https://git.zx2c4.com/wireguard-go/about/";
