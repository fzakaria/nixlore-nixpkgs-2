From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Wed, 20 Oct 2021 01:44:26 +0000
Message-ID: <138978.c947239026@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-947239026
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this PR is on hold, can we instead add some kind of warning message for users using a hostname with an underscore? I just encountered a person who had the same issues with NixOS without realizing that NixOS doesn't support underscores in the hostname.

```diff
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 4e20ec11846..83d8b1c1efb 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1185,7 +1185,11 @@ in
 
   config = {
 
-    warnings = concatMap (i: i.warnings) interfaces;
+    warnings = concatMap (i: i.warnings) interfaces ++
+      lib.optional ((builtins.match ".*([_]).*" cfg.hostName) == [ "_" ]) ''
+        using underscores in `networking.hostName` can cause problems
+        See https://github.com/NixOS/nixpkgs/issues/138962
+      '';
 
     assertions =
       (forEach interfaces (i: {
```

this warns if _ is used in the hostname

however when building a test the warning is printed many times which will most likely get quite annoying
```
nix build -f nixos/tests/ipv6.nix
trace: warning: using underscores in `networking.hostName` can cause problems
See https://github.com/NixOS/nixpkgs/issues/138962

trace: warning: using underscores in `networking.hostName` can cause problems
See https://github.com/NixOS/nixpkgs/issues/138962

trace: warning: using underscores in `networking.hostName` can cause problems
See https://github.com/NixOS/nixpkgs/issues/138962
```




@blaggacao you've touched the code that generates 
```
error: Cannot create machines out of (client-defaults, client-global-setting, client-interface-setting)!
       All machines are referenced as python variables in the testing framework which will break the
       script when special characters are used.

       This is an IMPLEMENTATION ERROR and needs to be fixed. Meanwhile,
       please stick to alphanumeric chars and underscores as separation.
``` 
recently
