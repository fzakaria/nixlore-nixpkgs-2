From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add extraPackages to streamNixShellImage
Date: Wed, 11 Oct 2023 19:52:03 +0000
Message-ID: <260064.rc1355695827@nixpkgs.nixlore.dev>
In-Reply-To: <260064.rc1352057475@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev> <260064.rc1352057475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064#discussion_r1355695827
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1072,6 +1072,8 @@ rec {
>        command ? null
>      , # Same as `command`, but runs the command in a non-interactive shell instead. See `--run` in `man nix-shell`
>        run ? null
> +    , # Additional packages to add to the image, these will also be hardcoded into the exposed PATH
> +      extraPackages ? []

Hmm so kind of the main reason for `buildNixShellImagine` is for it to source the stdenv setup stuff and make it look very similar to a `nix-shell`, therefore also ensuring the binaries from `buildInputs` are on `PATH`, etc. But it seems like if you provide a custom command, that might not source the appropriate files to imitate `nix-shell` in the same way. Or how would that still work?
