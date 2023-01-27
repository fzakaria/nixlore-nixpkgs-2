From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: remove unused mkMerge
Date: Fri, 27 Jan 2023 01:21:37 +0000
Message-ID: <212599.c1405894930@nixpkgs.nixlore.dev>
In-Reply-To: <212599@nixpkgs.nixlore.dev>
References: <212599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212599#issuecomment-1405894930
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't. I am removing a function so naturally the indentation is reduced.

You don't need to change the indentation.

```diff
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 6c00fabaa18..667c5fcf6b6 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -147,7 +147,7 @@ in
 
   };
 
-  config = lib.mkIf cfg.enable (lib.mkMerge [
+  config = lib.mkIf cfg.enable
     {
       environment.systemPackages = [ cfg.package ]
         ++ lib.optional cfg.dockerCompat dockerCompat;
@@ -241,6 +241,5 @@ in
           '';
         }
       ];
-    }
-  ]);
+    };
 }

```
