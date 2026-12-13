From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/80] dnscrypt-proxy: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:02 +0000
Message-ID: <601985.patch.ee1c815a0b3d@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/ee1c815a0b3d23a28eb82af05fabbab669f28c3f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 4d46cb5ce1d8..a2cd75a55d14 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -33,6 +33,8 @@ buildGo127Module (finalAttrs: {
 
   passthru.tests = { inherit (nixosTests) dnscrypt-proxy; };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool that provides secure DNS resolution";
 
