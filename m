From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 04:16:54 +0000
Message-ID: <105026.rc538022076@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.56fcbcd15431@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.56fcbcd15431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r538022076
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30,7 +30,18 @@ in
> [...]
> +    { cc = null; extraAttrs.noCC = true; }
> +
> +    // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && (stdenv.hostPlatform != stdenv.buildPlatform)) {
> +      # TODO: This is a hack to use stdenvNoCC to produce a CF when cross
> +      # compiling. It's not very sound. The cross stdenv has:
> +      #   extraBuildInputs = [ targetPackages.darwin.apple_sdks.frameworks.CoreFoundation ]
> +      # and uses stdenvNoCC. In order to make this not infinitely recursive, we need to exclude
> +      # this extraBuildInput.

This looks similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/static.nix#L24. We may be able to remove that after this PR (should check that pkgsStatic. still works first)
