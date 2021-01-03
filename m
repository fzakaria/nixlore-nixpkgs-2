From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Sun, 03 Jan 2021 07:56:04 +0000
Message-ID: <108228.c753581912@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-753581912
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In kernel 5.8 added new capability - `CAP_PERFMON` - https://lwn.net/Articles/812719/
Service netdata with add `CAP_PERFMON` not working:
```
iff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index db51fdbd2c6..c2f5eb09371 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -175,6 +175,7 @@ in {
           "CAP_SYS_PTRACE"        # is required for apps plugin
           "CAP_SYS_RESOURCE"      # is required for ebpf plugin
           "CAP_NET_RAW"           # is required for fping app
+          "CAP_PERFMON"
         ];
         # Sandboxing
         ProtectSystem = "full";
@@ -205,7 +206,7 @@ in {

     security.wrappers."perf.plugin" = {
       source = "${cfg.package}/libexec/netdata/plugins.d/perf.plugin.org";
-      capabilities = "cap_sys_admin+ep";
+      capabilities = "cap_sys_admin,cap_perfmon+ep";
       owner = cfg.user;
       group = cfg.group;
       permissions = "u+rx,g+rx,o-rx";
@@ -213,7 +214,7 @@ in {

     security.wrappers."slabinfo.plugin" = {
       source = "${cfg.package}/libexec/netdata/plugins.d/slabinfo.plugin.org";
-      capabilities = "cap_dac_override+ep";
+      capabilities = "cap_dac_override,cap_perfmon+ep";
       owner = cfg.user;
       group = cfg.group;
       permissions = "u+rx,g+rx,o-rx";
```
