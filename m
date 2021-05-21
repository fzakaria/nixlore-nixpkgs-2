From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Fri, 21 May 2021 11:54:07 +0000
Message-ID: <123535.rc636858946@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc636852963@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc636852963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r636858946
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

Yes, indeed. I don't think there's a "right answer" here, but I think the current one should cover most use-cases. In this case, you can ignore the `bin` output, since it's more likely you want the main output of all paths, but if you really have a need for it, it's available. Or do you have a better idea of how this should work?
