From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.2.54.2 -> 2.3.56.5
Date: Sat, 12 Jun 2021 17:09:16 +0000
Message-ID: <126671.rc650413655@nixpkgs.nixlore.dev>
In-Reply-To: <126671.rc650412555@nixpkgs.nixlore.dev>
References: <126671@nixpkgs.nixlore.dev> <126671.rc650412555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126671#discussion_r650413655
X-GitHub-Login: cab404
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

Ehm, we need to remove PS postInstall, or it would mess stuff up
