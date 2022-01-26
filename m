From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.24.1 -> 0.25.3
Date: Wed, 26 Jan 2022 03:16:39 +0000
Message-ID: <156627.c1021823810@nixpkgs.nixlore.dev>
In-Reply-To: <156627@nixpkgs.nixlore.dev>
References: <156627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156627#issuecomment-1021823810
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because of the recent bump from fluxcd to Go 1.17: https://github.com/fluxcd/flux2/releases/tag/v0.25.0

I am in an impure environment, but this diff should help:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92118559..f9a6b294 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26708,7 +26708,9 @@ with pkgs;
 
   fluxctl = callPackage ../applications/networking/cluster/fluxctl { };
 
-  fluxcd = callPackage ../applications/networking/cluster/fluxcd { };
+  fluxcd = callPackage ../applications/networking/cluster/fluxcd {
+    buildGoModule = buildGo117Module;
+  };
 
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
```

Until https://github.com/NixOS/nixpkgs/pull/154059 is merged we probably need to work like this in some packages (like linkerd-edge  @superherointj per https://github.com/linkerd/linkerd2/releases/tag/edge-21.12.1).
