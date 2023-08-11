From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] nixos/systemd: check that services actually run something
Date: Fri, 11 Aug 2023 18:32:36 +0000
Message-ID: <248568.patch.a0057bb1b642@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/a0057bb1b642ff869264178961b8b55da8153202
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid the situation where a service unit file may have a [Unit] but
no valid [Service].

For now emit a warning as this could be a breaking change.

Co-authored-by: Parnell Springmeyer <parnell@arista.com>
---
 nixos/modules/system/boot/systemd.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index ff002d87a120..ac6b6e85da15 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -26,6 +26,9 @@ let
     mountToUnit
     automountToUnit
     sliceToUnit;
+  enabledUpstreamSystemUnits = filter (n: ! elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
+
+  knownEnabledServices = [ "nix-daemon" ];
 
   upstreamSystemUnits =
     [ # Targets.
@@ -726,6 +729,12 @@ in
             type = service.serviceConfig.Type or "";
             restart = service.serviceConfig.Restart or "no";
             hasDeprecated = builtins.hasAttr "StartLimitInterval" service.serviceConfig;
+            hasStartCmd = svc:
+              svc.script != ""
+              || svc.serviceConfig?ExecStart
+              || svc.serviceConfig?ExecStop;
+            templateUnit = builtins.match "^(.*@).*" name;
+            template = builtins.elemAt templateUnit 0;
           in
             concatLists [
               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
@@ -737,6 +746,14 @@ in
               (optional (service.reloadIfChanged && service.reloadTriggers != [])
                 "Service '${name}.service' has both 'reloadIfChanged' and 'reloadTriggers' set. This is probably not what you want, because 'reloadTriggers' behave the same whay as 'restartTriggers' if 'reloadIfChanged' is set."
               )
+              (optional
+                (service.enable
+                  && !hasStartCmd service
+                  && !(lib.elem name knownEnabledServices)
+                  && !(!isNull templateUnit && cfg.services?${template} && hasStartCmd cfg.services.${template})
+                  && !(lib.elem "${name}.service" enabledUpstreamSystemUnits)
+                  && builtins.all (p: isNull ((builtins.match "^${name}.*") p.name)) cfg.packages)
+                "Service `${name}' is enabled and missing a `script' or one of ExecStart, ExecStop or SuccessAction.")
             ]
         )
         cfg.services
@@ -778,7 +795,6 @@ in
         ${concatStrings (mapAttrsToList (exec: target: "ln -s ${target} $out/${exec};\n") links)}
       '';
 
-      enabledUpstreamSystemUnits = filter (n: ! elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
       enabledUnits = filterAttrs (n: v: ! elem n cfg.suppressedSystemUnits) cfg.units;
     in ({
       "systemd/system".source = generateUnits "system" enabledUnits enabledUpstreamSystemUnits upstreamSystemWants;
