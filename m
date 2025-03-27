From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Thu, 27 Mar 2025 16:03:35 +0000
Message-ID: <244934.c2758586322@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2758586322
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.writeShellApplication` creates a package, so you should be able to add it as a new item in the existing `environment.systemPackages` list.

```patch
@@ -195,6 +195,12 @@
     mangohud
     libdvdcss
     moonlight-qt
+    (pkgs.writeShellApplication {
+      name = "handbrake";
+      text = ''
+        LD_LIBRARY_PATH=/run/opengl-driver/lib:${LD_LIBRARY_PATH-} ${lib.getExe pkgs.handbrake} "$@"
+      '';
+    })
   ];
 
   # Xbox wireless adapter?
```
