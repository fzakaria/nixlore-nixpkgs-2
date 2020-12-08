From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Tue, 08 Dec 2020 09:15:05 +0000
Message-ID: <106336.rc538165161@nixpkgs.nixlore.dev>
In-Reply-To: <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
References: <106336@nixpkgs.nixlore.dev> <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106336#discussion_r538165161
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -54,6 +54,10 @@ in
>  
>          environment = { LD_LIBRARY_PATH = nssModulesPath; };
>  
> +        # We need to start nscd early because different systemd services that
> +        # depend on dynamic users need it to have access to pam_systemd
> +        before = [ "sysinit.target" ];

This won't work. Early-boot services need to be marked `DefaultDependencies=false` otherwise systemd will add an implicit dependency `after=sysinit.target`. Early boot-services also need to be more explicit about their relative ordering to other early-boot services so that they do not get started _too early_. 

Please use this patch instead: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-736541980

```diff
diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index d720f254b81..5703fd04421 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -79,6 +79,16 @@ in
                 "${nscd}/sbin/nscd --invalidate hosts"
               ];
           };
+
+        # We need system users to be resolveable in late-boot.  nscd is the proxy between
+        # nss-modules in NixOS and thus if you have nss-modules providing system users
+        # (e.g. when using DynamicUser) then nscd needs to be available before late-boot is ready
+        # We add a dependency of sysinit.target to nscd to ensure
+        # these units are started after nscd is fully started.
+        unitConfig.DefaultDependencies = false;
+        wantedBy = [ "sysinit.target" ];
+        before = [ "sysinit.target" "shutdown.target" ];
+        conflicts = [ "shutdown.target" ];
+        wants = [ "local-fs.target" ];
+        after = [ "local-fs.target" ];
       };
 
   };
```
