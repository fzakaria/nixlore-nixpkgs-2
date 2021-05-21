From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Fri, 21 May 2021 15:46:09 +0000
Message-ID: <123535.rc637021743@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc636852963@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc636852963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r637021743
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -300,6 +300,13 @@ rec {
> [...]
>     * ...
>     *
> +
> +   * # creates multiple outputs, where the `out` output is the result
> +   * # of combining the main outputs of all packages in `paths`, and
> +   * # `bin` and `dev` are the result of combining their corresponding
> +   * # outputs of all packages in `paths`
> +   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "bin" "dev" ]; }

I've updated the example a bit, removing the `bin` output and adding `man` instead. I also added a comment about explicitly using `<pkg>.out` for packages where it's not the main output. I guess an alternative to this would be to call our main output something different, like `all_mains`, and let the others be pure summations of their respective outputs.
