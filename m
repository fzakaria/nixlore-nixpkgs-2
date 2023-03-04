From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/google-oslogin: start after network target
Date: Sat, 04 Mar 2023 15:12:21 +0000
Message-ID: <219510.patch.e911e0cd95b5@nixpkgs.nixlore.dev>
In-Reply-To: <219510@nixpkgs.nixlore.dev>
References: <219510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219510/commits/e911e0cd95b526f42ad259d687360485a590a570
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/google_oslogin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
index f75b4df1851a..ca290e474df3 100644
--- a/nixos/modules/security/google_oslogin.nix
+++ b/nixos/modules/security/google_oslogin.nix
@@ -50,6 +50,9 @@ in
     systemd.packages = [ package ];
     systemd.timers.google-oslogin-cache.wantedBy = [ "timers.target" ];
 
+    # Without network this will fail to fetch users which causes sudo not to work.
+    systemd.services.google-oslogin-cache.after = [ "network.target" ];
+
     # enable the nss module, so user lookups etc. work
     system.nssModules = [ package ];
     system.nssDatabases.passwd = [ "cache_oslogin" "oslogin" ];
