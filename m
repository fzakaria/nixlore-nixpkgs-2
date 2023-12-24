From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add commonServerConfig option
Date: Sun, 24 Dec 2023 15:13:37 +0000
Message-ID: <240429.c1868539193@nixpkgs.nixlore.dev>
In-Reply-To: <240429@nixpkgs.nixlore.dev>
References: <240429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240429#issuecomment-1868539193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I just tried to use nixos-modules with a friend that isn't using my nixpkgs fork and he ran into [this option being undefined](https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/nginx.nix#L102-L104).

I can't think of way to rewrite this without causing an infinite recursion, since I need to access the attrNames of virtualHosts before I can fully evaluate the inside of it.

That's the diff I tried:

```diff
diff --git a/modules/nginx.nix b/modules/nginx.nix
index 49d8904..55647d3 100644
--- a/modules/nginx.nix
+++ b/modules/nginx.nix
@@ -99,10 +99,6 @@
           zstd_types application/x-nix-archive;
         '';

-        commonServerConfig = lib.mkIf cfg.setHSTSHeader /* nginx */ ''
-          more_set_headers "Strict-Transport-Security: max-age=63072000; includeSubDomains; preload";
-        '';
-
         package = lib.mkIf cfg.quic.enable pkgs.nginxQuic; # based on pkgs.nginxMainline

         recommendedBrotliSettings = lib.mkIf cfg.allCompression true;
@@ -157,7 +153,11 @@

               quic = lib.mkIf cfg.quic.enable true;
             };
-          };
+          } // (lib.mkIf cfg.setHSTSHeader (map (virtualHost: {
+            virtualHost.extraConfig = /* nginx */ ''
+              more_set_headers "Strict-Transport-Security: max-age=63072000; includeSubDomains; preload";
+            '';
+          }) (lib.attrNames cfg.virtualHosts)));
       };
     };
```

If you have an alternative to this PR, please let me know.
