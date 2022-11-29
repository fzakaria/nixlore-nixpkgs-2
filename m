From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxd: disable systemd-oomd to avoid degraded system state
Date: Tue, 29 Nov 2022 12:37:37 +0000
Message-ID: <203591.patch.f8698d565515@nixpkgs.nixlore.dev>
In-Reply-To: <203591@nixpkgs.nixlore.dev>
References: <203591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203591/commits/f8698d565515f2783467d22ec886d0354d1ba933
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"virtualisation.lxd.enable = true" sets
"systemd.enableUnifiedCgroupHierarchy = false", and that breaks
systemd-oomd:

  $ systemctl status systemd-oomd
  ○ systemd-oomd.service - Userspace Out-Of-Memory (OOM) Killer
       Loaded: loaded (/etc/systemd/system/systemd-oomd.service; enabled; preset: enabled)
      Drop-In: /nix/store/f2sd4r00203m8qli3pb3dr7hh4l7a30i-system-units/systemd-oomd.service.d
               └─overrides.conf
       Active: inactive (dead)
  TriggeredBy: × systemd-oomd.socket
    Condition: start condition failed at Tue 2022-11-29 12:28:21 UTC; 3s ago
               └─ ConditionControlGroupController=v2 was not met
         Docs: man:systemd-oomd.service(8)

  Nov 29 12:28:21 machine systemd[1]: Userspace Out-Of-Memory (OOM) Killer was skipped because of a failed condition check (ConditionControlGroupController=v2).
  Nov 29 12:28:21 machine systemd[1]: Userspace Out-Of-Memory (OOM) Killer was skipped because of a failed condition check (ConditionControlGroupController=v2).
  Nov 29 12:28:21 machine systemd[1]: Userspace Out-Of-Memory (OOM) Killer was skipped because of a failed condition check (ConditionControlGroupController=v2).
  [...snip repeated lines...]

This leaves the system in a degraded state and `systemd is-system-running`
fails. Better disable systemd-oomd to begin with.

Ref https://github.com/NixOS/nixpkgs/issues/195085
---
 nixos/modules/virtualisation/lxd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index e3eb519b7ddd..e07b6119a4bf 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -112,6 +112,10 @@ in {
     # TODO: remove once LXD gets proper support for cgroupsv2
     # (currently most of the e.g. CPU accounting stuff doesn't work)
     systemd.enableUnifiedCgroupHierarchy = false;
+    # systemd-oomd is marked as failed unless we have cgroupsv2
+    # ("Userspace Out-Of-Memory (OOM) Killer was skipped because of a failed condition check (ConditionControlGroupController=v2)"),
+    # so disable.
+    systemd.services.systemd-oomd.enable = false;
 
     systemd.sockets.lxd = {
       description = "LXD UNIX socket";
