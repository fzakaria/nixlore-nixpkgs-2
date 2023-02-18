From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lattice Diamond packaging improvements
Date: Sat, 18 Feb 2023 12:52:56 +0000
Message-ID: <216946.rc1111013323@nixpkgs.nixlore.dev>
In-Reply-To: <216946.patch.2d4162d218b1@nixpkgs.nixlore.dev>
References: <216946@nixpkgs.nixlore.dev> <216946.patch.2d4162d218b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216946#discussion_r1111013323
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/lattice-diamond/default.nix b/pkgs/development/embedded/fpga/lattice-diamond/default.nix
> @@ -79,19 +79,22 @@ stdenv.mkDerivation {
> [...]
> +                --set-rpath "$libPath:$out/$prefix/bin/lin64:$out/$prefix/ispfpga/bin/lin64" \
> +                --force-rpath \
>                  $f
>          done
>      done
>  
> +    # Patch absolute /usr/bin/id path in script
> +    sed -i -e "s#/usr/bin/id#$(which id)#" $out/$prefix/synpbase/bin/config/platform_set

This pulls in the host builder `id` which might not be the same as the target `id`.

I think the correct way to do this is `${coreutils}/bin/id` and pulling in coreutils into scope from the fixpoint (ie. adding it to the arguments of this callPackage-compatible function).
