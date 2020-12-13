From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Sun, 13 Dec 2020 16:31:31 +0000
Message-ID: <105674.rc541958372@nixpkgs.nixlore.dev>
In-Reply-To: <105674.patch.9062c1ecffe7@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev> <105674.patch.9062c1ecffe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#discussion_r541958372
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $grr
> +      ORIGIN=$(patchelf --print-rpath $grr)
> +      patchelf --set-rpath "${stdenv.lib.makeLibraryPath buildInputs}:$ORIGIN" $grr
> +    '';
> +  };
> +in
> +
> +# a dependency of the `proxy` component of radicle-upstream (radicle-macros

Maybe prefix this comment with a `FIXME:`.
