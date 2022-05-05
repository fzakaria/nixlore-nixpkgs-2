From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 22:57:33 +0000
Message-ID: <147486.rc866371776@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866371776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -52,56 +28,61 @@ let
> [...]
> +          }/pre-built/${mosflmName}-osx-64-noX11.zip";
> +        sha256 = "1da5wimv3kl8bccp49j69vh8gi28cn7axg59lrmb38s68c618h7j";
> +      }
> +    else
> +      fetchurl {
> +        url = "https://www.mrc-lmb.cam.ac.uk/${mosflmName}/${mosflmName}/ver${
> +            builtins.replaceStrings [ "." ] [ "" ] mosflmVersion
> +          }/pre-built/${mosflmName}-linux-64-noX11.zip";

```suggestion
        url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${lib.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-linux-64-noX11.zip";
```
