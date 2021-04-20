From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index fix parameter Security default value
Date: Tue, 20 Apr 2021 20:57:47 +0000
Message-ID: <119961.c823595943@nixpkgs.nixlore.dev>
In-Reply-To: <119961@nixpkgs.nixlore.dev>
References: <119961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119961#issuecomment-823595943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the input would be:

```nix
{ nixpkgs.overlays = [ ( self: super: {
    nix-index = pkgs.callPackage ./extra-pkgs/nix-index/default.nix {
      inherit (darwin.apple_sdk.frameworks) Security;
    };
  } ) ]; }
```

and the correct overlay syntax would be:

```nix
{ nixpkgs.overlays = [
  ( self: super: {
    rnix-hashes = super.rnix-hashes.overrideAttrs (
      oldAttrs: rec {
        buildType = "debug";
      }
    );
  })
]; }
```
