From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:12:35 +0000
Message-ID: <108562.rc558764505@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558609928@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558609928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558764505
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
> @@ -0,0 +1,83 @@
> [...]
> +                makeWrapper "${octave}/bin/$prg" "$out/bin/$prg" --set OCTAVE_SITE_INITFILE "$out/share/octave/site/m/startup/octaverc"
> +             fi
> +         done
> +         cd $out
> +      fi
> +
> +      # Remove symlinks to the input tarballs, they aren't needed.
> +      rm $out/*.tar.gz

Correct. However, the package that octave compiles with `pkg build` should always produce a tarball. I am not sure about a better way to handle the removal of the compressed (potentially) compiled package from the environment's `$out` root.
