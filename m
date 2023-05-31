From: "silverjam" <silverjam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 31 May 2023 00:38:57 +0000
Message-ID: <153072.c1569325202@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1569325202
X-GitHub-Login: silverjam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works well on my machine with XFCE desktop (since I guess it doesn't use Wayland?) -- I've also disable sound since it's a laboratory machine.

For what it's worth, I made the following changes to load this into my `configuration.nix`:

```diff
-  imports =
-    [ # Include the results of the hardware scan.
-      ./hardware-configuration.nix
-    ];
+  # Loads up NoMachine package from https://github.com/NixOS/nixpkgs/pull/153072
+  imports = let
+      nixpkgs-tars = "https://github.com/NixOS/nixpkgs/archive/";
+      pr153072 = builtins.fetchTarball "${nixpkgs-tars}63686e66b7441ef5d5e7a6277d1c36c413548b05.tar.gz";
+    in
+      [ # Include the results of the hardware scan.
+        ./hardware-configuration.nix
+        (import "${pr153072}/nixos/modules/services/admin/nomachine.nix")
+      ];
+
+  disabledModules = [
+    "pkgs/tools/admin/nomachine-client/default.nix"
+  ];
```

```diff
-  nixpkgs.config.allowUnfree = true;
+  nixpkgs.config = {
+    # Allow unfree packages
+    allowUnfree = true;
+    # Loads up NoMachine package from https://github.com/NixOS/nixpkgs/pull/153072
+    packageOverrides = pkgs:
+      let
+        nixpkgs-tars = "https://github.com/NixOS/nixpkgs/archive/";
+        pr153072 = builtins.fetchTarball "${nixpkgs-tars}63686e66b7441ef5d5e7a6277d1c36c413548b05.tar.gz";
+      in
+    {
+        nomachine = pkgs.callPackage (import "${pr153072}/pkgs/tools/admin/nomachine/default.nix") {};
+    };
+  };
+
```

Then adding this to enable the service:

```
services.nxserver.enable = true
```

(Also need to either disable firewall, or allow NX ports).
