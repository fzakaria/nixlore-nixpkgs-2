From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/80] zabbixctl: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:04 +0000
Message-ID: <601985.patch.cbe581fb6baf@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/cbe581fb6bafed4f81bfa14931b41c0a38d8c086
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbixctl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/za/zabbixctl/package.nix b/pkgs/by-name/za/zabbixctl/package.nix
index 12f4e74e888e..0a8de35fe228 100644
--- a/pkgs/by-name/za/zabbixctl/package.nix
+++ b/pkgs/by-name/za/zabbixctl/package.nix
@@ -22,6 +22,8 @@ buildGoModule {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Most effective way for operating in Zabbix Server";
     homepage = "https://github.com/kovetskiy/zabbixctl";
