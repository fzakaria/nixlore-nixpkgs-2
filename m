From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Fri, 21 May 2021 12:33:59 +0000
Message-ID: <123535.rc636882047@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc636852963@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc636852963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r636882047
X-GitHub-Login: jtojnar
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

Yeah, I do not think there is right answer either. But we probably should not include things like this in an example – I would either remove the `bin` output or use `openssl.out`. And add a comment emphasizing that behaviour.
