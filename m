From: "Douglas Vought" <doug@vought.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freeswitch: add Erlang native build input Erlang is required as a native build input to compile `mod_erlang_event` and `mod_kazoo`.
Date: Sun, 13 Aug 2023 05:28:38 +0000
Message-ID: <248834.patch.7aea1136eeda@nixpkgs.nixlore.dev>
In-Reply-To: <248834@nixpkgs.nixlore.dev>
References: <248834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248834/commits/7aea1136eedaab5a7f614dfb32af34b2c6dff0eb
X-GitHub-Login: voughtdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/freeswitch/modules.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sip/freeswitch/modules.nix b/pkgs/servers/sip/freeswitch/modules.nix
index c0f64c91a6bb..af362968da17 100644
--- a/pkgs/servers/sip/freeswitch/modules.nix
+++ b/pkgs/servers/sip/freeswitch/modules.nix
@@ -12,6 +12,7 @@
 , spandsp3
 , sofia_sip
 , libks
+, erlang
 }:
 
 let
@@ -149,7 +150,7 @@ in
     cdr_mongodb = mk "event_handlers/mod_cdr_mongodb" [] [];
     cdr_pg_csv = mk "event_handlers/mod_cdr_pg_csv" [] [];
     cdr_sqlite = mk "event_handlers/mod_cdr_sqlite" [] [];
-    erlang_event = mk "event_handlers/mod_erlang_event" [] [];
+    erlang_event = mk "event_handlers/mod_erlang_event" [] [ erlang ];
     event_multicast = mk "event_handlers/mod_event_multicast" [] [];
     event_socket = mk "event_handlers/mod_event_socket" [] [];
     fail2ban = mk "event_handlers/mod_fail2ban" [] [];
@@ -157,7 +158,7 @@ in
     json_cdr = mk "event_handlers/mod_json_cdr" [] [];
     radius_cdr = mk "event_handlers/mod_radius_cdr" [] [];
     odbc_cdr = mk "event_handlers/mod_odbc_cdr" [] [];
-    kazoo = mk "event_handlers/mod_kazoo" [] [];
+    kazoo = mk "event_handlers/mod_kazoo" [] [ erlang ];
     rayo = mk "event_handlers/mod_rayo" [] [];
     smpp = mk "event_handlers/mod_smpp" [] [];
     snmp = mk "event_handlers/mod_snmp" [] [];
