From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: Remove `reloadIfChanged = true`
Date: Wed, 16 Jun 2021 19:02:12 +0000
Message-ID: <127063.c862634269@nixpkgs.nixlore.dev>
In-Reply-To: <127063@nixpkgs.nixlore.dev>
References: <127063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127063#issuecomment-862634269
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will this variant work? Not checked:

```diff
diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 0c24972823d..0b4a4c16212 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -264,9 +264,9 @@ in
       unitConfig.Documentation = "man:fail2ban(1)";

       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/fail2ban-server -xf start";
-        ExecStop = "${cfg.package}/bin/fail2ban-server stop";
-        ExecReload = "${cfg.package}/bin/fail2ban-server reload";
+        ExecStart = "/run/wrappers/bin/fail2ban-server -xf start";
+        ExecStop = "/run/wrappers/bin/fail2ban-server stop";
+        ExecReload = "/run/wrappers/bin/fail2ban-server reload";
         Type = "simple";
         Restart = "on-failure";
         PIDFile = "/run/fail2ban/fail2ban.pid";
@@ -318,5 +318,7 @@ in
       enabled = true
       port    = ${concatMapStringsSep "," (p: toString p) config.services.openssh.ports}
     '';
+
+    security.wrappers.fail2ban-server.source = "${cfg.package}/bin/fail2ban-server";
   };
 }
```
