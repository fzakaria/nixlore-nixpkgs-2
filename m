From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Sat, 24 Apr 2021 09:28:54 +0000
Message-ID: <95225.rc619634971@nixpkgs.nixlore.dev>
In-Reply-To: <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r619634971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/combined.nix b/pkgs/tools/graphics/mangohud/combined.nix
> @@ -0,0 +1,14 @@
> [...]
> +let
> +  mangohud_64 = pkgs.callPackage ./default.nix { inherit libXNVCtrl; };
> +  mangohud_32 = pkgs.pkgsi686Linux.callPackage ./default.nix { inherit libXNVCtrl; };
> +in
> +pkgs.buildEnv rec {
> +  name = "mangohud-${mangohud_64.version}";
> +
> +  paths = [ mangohud_32 ] ++ lib.lists.optionals stdenv.is64bit [ mangohud_64 ];

```suggestion
  paths = [ mangohud_32 ] ++ lib.optionals stdenv.is64bit [ mangohud_64 ];
```
