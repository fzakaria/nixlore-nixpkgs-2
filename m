From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix.agent: fix cross compilation
Date: Wed, 02 Feb 2022 03:40:57 +0000
Message-ID: <157792.patch.1fe8015b214f@nixpkgs.nixlore.dev>
In-Reply-To: <157792@nixpkgs.nixlore.dev>
References: <157792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157792/commits/1fe8015b214f084848ea64270897e1ec5cd48445
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/agent.nix b/pkgs/servers/monitoring/zabbix/agent.nix
index 269a8c6ba66f..f11af1809981 100644
--- a/pkgs/servers/monitoring/zabbix/agent.nix
+++ b/pkgs/servers/monitoring/zabbix/agent.nix
@@ -24,6 +24,10 @@ import ./versions.nix ({ version, sha256 }:
       "--with-libpcre"
       "--with-openssl=${openssl.dev}"
     ];
+    makeFlags = [
+      "AR:=$(AR)"
+      "RANLIB:=$(RANLIB)"
+    ];
 
     postInstall = ''
       cp conf/zabbix_agentd/*.conf $out/etc/zabbix_agentd.conf.d/
