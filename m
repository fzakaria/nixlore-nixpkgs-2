From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-v2ray-plugin: add comments about no auto update
Date: Wed, 15 Mar 2023 07:59:41 +0000
Message-ID: <221280.patch.102bed5081ef@nixpkgs.nixlore.dev>
In-Reply-To: <221280@nixpkgs.nixlore.dev>
References: <221280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221280/commits/102bed5081efeb8d3045aab6a8ae5707276a6dd4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
index b42252136517..24aaebe9d02c 100644
--- a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
+++ b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
@@ -3,6 +3,9 @@
 buildGoModule rec {
   pname = "shadowsocks-v2ray-plugin";
   version = "1.3.1";
+  # Version 1.3.2 has runtime failures with Go 1.19
+  # https://github.com/NixOS/nixpkgs/issues/219343
+  # https://github.com/shadowsocks/v2ray-plugin/issues/292
   # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
