From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Sun, 13 Dec 2020 16:28:27 +0000
Message-ID: <105674.rc541957834@nixpkgs.nixlore.dev>
In-Reply-To: <105674.patch.9062c1ecffe7@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev> <105674.patch.9062c1ecffe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#discussion_r541957834
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    '';
> +
> +    postFixup = ''
> +      grr=$out/bin/git-remote-rad
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $grr
> +      ORIGIN=$(patchelf --print-rpath $grr)
> +      patchelf --set-rpath "${stdenv.lib.makeLibraryPath buildInputs}:$ORIGIN" $grr
> +    '';

You might want to use `autoPatchelfHook` for this. All you need to do is add it to `nativeBuildInputs`, and it would figure out everything for you. It also has the added benefit of erroring out when it finds a missing library dependency.
