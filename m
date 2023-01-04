From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Wed, 04 Jan 2023 20:29:05 +0000
Message-ID: <109457.c1371386736@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1371386736
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli rechecking with `system.nssModules` - not working:
```diff
diff --git a/nixos/modules/security/tcb.nix b/nixos/modules/security/tcb.nix
index 1c1b550f417..8e28ac5da22 100644
--- a/nixos/modules/security/tcb.nix
+++ b/nixos/modules/security/tcb.nix
@@ -12,7 +12,9 @@ in {
   };

   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.tcb.bin pkgs.tcb.out ];
+    environment.systemPackages = [ pkgs.tcb.bin ];
+
+    system.nssModules = [ pkgs.tcb.out ];

     security.wrappers = {
       tcb_chkpwd = {
```

Need to find a way to load the libnss module.
