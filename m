From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 21 Sep 2023 15:29:38 +0000
Message-ID: <241973.c1729817419@nixpkgs.nixlore.dev>
In-Reply-To: <241973@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#issuecomment-1729817419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got it working:

```diff
diff --git machines/hydrogen/configuration.nix machines/hydrogen/configuration.nix
index d608888..d693698 100644
--- machines/hydrogen/configuration.nix
+++ machines/hydrogen/configuration.nix
@@ -1012,7 +1012,7 @@
           })
         ];
         log_config = pkgs.writeText "synapse-log_config.yaml"
-          (lib.readFile (pkgs.path + "/nixos/modules/services/matrix/synapse-log_config.yaml") + ''
+          (lib.readFile (options.services.matrix-synapse.settings.type.getSubOptions {}).log_config.default + /* yaml */ ''
             loggers:
               synapse.http.matrixfederationclient:
                 level: ERROR
```
