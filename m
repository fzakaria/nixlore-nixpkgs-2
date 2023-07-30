From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Sun, 30 Jul 2023 17:57:02 +0000
Message-ID: <202454.c1657230960@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1657230960
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg The closest possible "fix" in nixpkgs we could provide is this:

```diff
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index e72194653f30..73f8a42b1b03 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -234,6 +234,17 @@ in
       example = literalExpression "config.boot.kernelPackages.nvidiaPackages.legacy_340";
     };
 
+    hardware.nvidia.eglWaylandPackage = lib.mkOption {
+      type = types.package;
+      default = cfg.package;
+      defaultText = literalExpression "hardware.nvidia.package";
+      description = lib.mkdDoc ''
+        The egl-wayland package to use. This can be used to override
+        the driver-provided library with the one provided by NixOS.
+      '';
+      example = literalExpression "pkgs.egl-wayland";
+    };
+
     hardware.nvidia.open = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -382,9 +393,14 @@ in
       source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
     };
 
-    # 'nvidia_x11' installs it's files to /run/opengl-driver/...
-    environment.etc."egl/egl_external_platform.d".source =
-      "/run/opengl-driver/share/egl/egl_external_platform.d/";
+    environment.etc."egl/egl_external_platform.d".text = ''
+      {
+        "file_format_version" : "1.0.0",
+        "ICD" : {
+          "library_path" : "${cfg.eglWaylandPackage}/lib/libnvidia-egl-wayland.so"
+        }
+      }
+    '';
 
     hardware.opengl.extraPackages = [
       nvidia_x11.out
```

It still requires users chasing down the bug and finding this ticket, or elsehow realizing it's caused by an outdated egl-wayland library. And even then it's still not particularly clean.

The problem is that nvidia's actually shipping driver is bugged, and short of patching out the version of the library they're shipping we can't do much about it.

It's a shame to see the latest driver is *still* shipping with an outdated library:

```console
tlater ../Documents/Projects/Nix/nixpkgs $ ls -l /nix/store/4rkbmx8rg7aybci75yha52yipwa1w4z2-nvidia-x11-535.86.05-6.4.4/lib/libnvidia-egl-wayland.so
lrwxrwxrwx 31 root  1 Jan  1970 /nix/store/4rkbmx8rg7aybci75yha52yipwa1w4z2-nvidia-x11-535.86.05-6.4.4/lib/libnvidia-egl-wayland.so -> libnvidia-egl-wayland.so.1.1.11
```

We could maybe consider adding a `hardware.nvidia.enableVideoAcceleration` option that enables this hack and all the various other things you need to do to make the nvidia-vaapi thing actually work? That feels more like a nixos-hardware level thing though, given how far we need to venture from upstream.
