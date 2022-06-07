From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Tue, 07 Jun 2022 21:48:56 +0000
Message-ID: <176464.rc891737424@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891737424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17565,7 +17565,9 @@ with pkgs;
>    gns3-gui = gns3Packages.guiStable;
>    gns3-server = gns3Packages.serverStable;
>  
> -  gobject-introspection = callPackage ../development/libraries/gobject-introspection {
> +  gobject-introspection = if (stdenv.hostPlatform != stdenv.targetPlatform) then callPackage ../development/libraries/gobject-introspection/wrapper.nix { } else gobject-introspection-unwrapped;
> +
> +  gobject-introspection-unwrapped = callPackage ../development/libraries/gobject-introspection {

```suggestion
  gobject-introspection = if (stdenv.hostPlatform != stdenv.targetPlatform) then gobject-introspection-wrapped else gobject-introspection-unwrapped;
  
  gobject-introspection-wrapped = callPackage ../development/libraries/gobject-introspection/wrapper.nix { }

  gobject-introspection-unwrapped = callPackage ../development/libraries/gobject-introspection {
```
If we ever explicitly need the wrapped or unwrapped version we could do this to make issues easier to debug.
