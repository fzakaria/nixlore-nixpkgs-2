From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Mon, 03 Apr 2023 22:58:50 +0000
Message-ID: <169613.c1495092864@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1495092864
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current configuration enables the systemd-oomd daemon, which monitors units that have the `ManagedOOMSwap` or `ManagedOOMMemoryPressure` options set, but we don't set those on any unit by default.
It is not a no-op however if the user has enabled any of the `enableRootSlice`, `enableSystemSlice` or `enableUserServices` options provided by this module, or has manually set `ManagedOOMSwap` or `ManagedOOMMemoryPressure` on any unit.

I'd be in favour of keeping the daemon enabled by default, and make it monitor `system.slice` and all user slices just like Fedora does. Here is what a module copying the exact behaviour of Fedora could look like:
```diff
-    # Fedora enables the first and third option by default. See the 10-oomd-* files here:
-    # https://src.fedoraproject.org/rpms/systemd/tree/acb90c49c42276b06375a66c73673ac351025597
-    enableRootSlice = lib.mkEnableOption "oomd on the root slice (-.slice)";
-    enableSystemSlice = lib.mkEnableOption "oomd on the system slice (system.slice)";
-    enableUserServices = lib.mkEnableOption "oomd on all user services (user@.service)";

+    # Same defaults as Fedora, see the 10-oomd-* files here:
+    # https://src.fedoraproject.org/rpms/systemd/tree/1320fc300948e7c12d16ea8dd4e0fae3fd821d54
+    enableSystemSlice = lib.mkEnableOption "oomd on the system slice" // { default = true; };
+    enableUserSlices = lib.mkEnableOption "oomd on all user slices" // { default = true; };
```
```diff
-    systemd.slices."-".sliceConfig = lib.mkIf cfg.enableRootSlice {
-      ManagedOOMSwap = "kill";
-    };
-    systemd.slices."system".sliceConfig = lib.mkIf cfg.enableSystemSlice {
-      ManagedOOMSwap = "kill";
-    };
-    systemd.services."user@".serviceConfig = lib.mkIf cfg.enableUserServices {
-      ManagedOOMMemoryPressure = "kill";
-      ManagedOOMMemoryPressureLimit = "50%";
-    };

+    systemd.slices.system.sliceConfig = lib.mkIf cfg.enableSystemSlice {
+      ManagedOOMMemoryPressure = "kill";
+      ManagedOOMMemoryPressureLimit = "50%";
+    };
+    systemd.user.units.slice = lib.mkIf cfg.enableUserSlices {
+      text = ''
+        [Slice]
+        ManagedOOMMemoryPressure=kill
+        ManagedOOMMemoryPressureLimit=50%
+      '';
+      overrideStrategy = "asDropin";
+    };
```

I guess slightly modifying the behaviour of `enableSystemSlice` for the best is no big deal.
However, removing the `enableRootSlice` and `enableUserServices` options would be breaking changes, so should we keep them (disabled by default) for the time being, maybe with a deprecation warning?
