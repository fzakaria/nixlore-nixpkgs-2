From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: 4.6.14 -> 4.11.0
Date: Mon, 25 Apr 2022 00:37:06 +0000
Message-ID: <170122.rc857198357@nixpkgs.nixlore.dev>
In-Reply-To: <170122.patch.cfe0988e481a@nixpkgs.nixlore.dev>
References: <170122@nixpkgs.nixlore.dev> <170122.patch.cfe0988e481a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170122#discussion_r857198357
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/conda/default.nix b/pkgs/tools/package-management/conda/default.nix
> @@ -30,24 +31,37 @@
> [...]
> +    in
> +      runCommand "conda-install" { buildInputs = [ makeWrapper zlib]; }
> +        # on line 10, we have 'unset LD_LIBRARY_PATH'
> +        # we have to comment it out however in a way that the number of bytes in the
> +        # file does not change. So we replace the 'u' in the line with a '#'
> +        # The reason is that the binary payload is encoded as number
> +        # of bytes from the top of the installer script
> +        # and unsetting the library path prevents the zlib library from being discovered

My this must have taken a while to debug.  Thanks for the contribution!
