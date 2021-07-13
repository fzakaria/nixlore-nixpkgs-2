From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.3.56.5 -> 2.3.56.8
Date: Tue, 13 Jul 2021 06:10:18 +0000
Message-ID: <130028.rc668455246@nixpkgs.nixlore.dev>
In-Reply-To: <130028.rc668449391@nixpkgs.nixlore.dev>
References: <130028@nixpkgs.nixlore.dev> <130028.rc668449391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130028#discussion_r668455246
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -10,17 +10,19 @@ let
> [...]
> +      sha256 = "sha256-W+0lbwWoaqaKqUWyFdETi6F/5dMfad+aUhNohG7O+Mg=";
>        rev = version;
>        fetchSubmodules = true;
>      };
>  
>      # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary.
>      postInstall = null;
> +    dontStrip = true;

Several (a lot, if ag is to be believed) other packages are already come with disabled stripping. I guessed that people are okay merging such stuff.

Symbols are needed due to frequent crashes. It's a lot more convenient to have symbols enabled.

Also, an option would mean that you will recompile super-slicer yourself, and that's unbearable on print netbooks you usually use this software from — it takes 10 minutes even on a ±powerful machine.

Another option would be to separate symbols into another output?
