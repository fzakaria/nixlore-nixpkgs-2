From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Tue, 04 Oct 2022 21:44:51 +0000
Message-ID: <169613.c1267612795@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1267612795
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests don't seem to work: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-oomd.x86_64-linux

The OOM prevention of backdoor service is incorrect. `ManagedOOMMemoryPressure=auto` would inherit the parent slice's behavior, which is `kill` from `-.slice`.

This would pass the test,
```diff
diff --git a/nixos/tests/systemd-oomd.nix b/nixos/tests/systemd-oomd.nix
index f0b5a5f8e01..7293b91473a 100644
--- a/nixos/tests/systemd-oomd.nix
+++ b/nixos/tests/systemd-oomd.nix
@@ -15,7 +15,10 @@ import ./make-test-python.nix ({ pkgs, ... }:
       serviceConfig.ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
     };
     # Do not kill the backdoor
-    systemd.services.backdoor.serviceConfig.ManagedOOMMemoryPressure = "auto";
+    systemd.services.backdoor.serviceConfig = {
+      ManagedOOMPreference = "omit";
+      OOMScoreAdjust = -1000;
+    };
 
     virtualisation.memorySize = 1024;
   };
```

But with this patch applied, the test still first triggers the kernel OOM killer to kill the `testservice`, and follows by systemd-oomd killing some other services. systemd-oomd never runs before the kernel OOM killer. Not sure if that's expected.
