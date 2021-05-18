From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 18:09:53 +0000
Message-ID: <123557.c843412839@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843412839
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is not required? (saw it somewhere on the IRC)

``` patch
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -180,7 +180,7 @@ let
           # Cross compiled bootstrap tools
           aarch64-darwin =
             let
-              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; crossSystem = "aarch64-darwin"; };
+              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "aarch64-darwin"; };
             in {
               # Distribution only for now
               inherit (bootstrap) dist;
```
