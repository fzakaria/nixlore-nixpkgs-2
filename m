From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Sun, 25 Apr 2021 08:21:28 +0000
Message-ID: <95225.rc619773832@nixpkgs.nixlore.dev>
In-Reply-To: <95225.rc619634935@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.rc619634935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r619773832
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/combined.nix b/pkgs/tools/graphics/mangohud/combined.nix
> @@ -0,0 +1,14 @@
> [...]
> +, libXNVCtrl
> +}:
> +let
> +  mangohud_64 = pkgs.callPackage ./default.nix { inherit libXNVCtrl; };
> +  mangohud_32 = pkgs.pkgsi686Linux.callPackage ./default.nix { inherit libXNVCtrl; };
> +in
> +pkgs.buildEnv rec {
> +  name = "mangohud-${mangohud_64.version}";

If you rename it to pname it prints this:
```
error: anonymous function at /home/nix/nixpkgs/pkgs/build-support/buildenv/default.nix:8:2 called without required argument 'name'

       at /home/nix/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
```
