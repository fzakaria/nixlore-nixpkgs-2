From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncplay: add saltFile and extraArgs option
Date: Thu, 11 May 2023 12:33:41 +0000
Message-ID: <220096.rc1191109661@nixpkgs.nixlore.dev>
In-Reply-To: <220096.rc1190205783@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev> <220096.rc1190205783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096#discussion_r1191109661
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -7,6 +7,7 @@ let
>  
>    cmdArgs =
>      [ "--port" cfg.port ]
> +    ++ cfg.extraArgs
>      ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
>      ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ];

Using *nixpkgs-fmt* would move lines 11 and 12 one indent further out:

```patch
diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index bf55a904d37..4b70cea543d 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -5,11 +5,12 @@ with lib;
 let
   cfg = config.services.syncplay;

-  cmdArgs =
-    [ "--port" cfg.port ]
-    ++ cfg.extraArgs
-    ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
-    ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ];
+  cmdArgs = [
+    "--port"
+    cfg.port
+  ] ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
+  ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ]
+  ++ cfg.extraArgs;

 in
 {
```

Whereas the only moving the *extraArgs* line to the end would still keep the port-related list in a single line if written like this, so I'd go for this one for legibility (and also consistency since the lists used for `optionals` are on one line too):

```patch
diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index dc2401533e2..73e1460fa67 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -7,9 +7,9 @@ let

   cmdArgs =
     [ "--port" cfg.port ]
-    ++ cfg.extraArgs
     ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
-    ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ];
+    ++ optionals (cfg.certDir != null) [ "--tls" cfg.certDir ]
+    ++ cfg.extraArgs;

 in
 {
```

(I also threw nixpkgs-fmt against the file once, adding minor changes in unrelated places)
