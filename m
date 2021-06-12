From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.2.54.2 -> 2.3.56.5
Date: Sat, 12 Jun 2021 19:45:37 +0000
Message-ID: <126671.rc650429192@nixpkgs.nixlore.dev>
In-Reply-To: <126671.rc650412555@nixpkgs.nixlore.dev>
References: <126671@nixpkgs.nixlore.dev> <126671.rc650412555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126671#discussion_r650429192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -10,20 +10,19 @@ let
> [...]
> +      sha256 = "sha256-Q0gE0+A9WvwCCRt67W/MuF4lvFFlRNoyPwO4s+nr478=";
>        rev = version;
> +      fetchSubmodules = true;
>      };
>  
> +    # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary.
> +    postInstall = "";
> +

I didn't see that we are overwriting prusa-slicer here.

I still would prefer to overwrite postInstall with null instead of empty string if possible.
