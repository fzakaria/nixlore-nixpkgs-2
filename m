From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Fri, 21 May 2021 15:57:29 +0000
Message-ID: <123535.rc637032429@nixpkgs.nixlore.dev>
In-Reply-To: <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r637032429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -300,6 +300,18 @@ rec {
> [...]
> +   * # of combining the main outputs of all packages in `paths`, and
> +   * # `dev` and `man` are the result of combining their corresponding
> +   * # outputs of all packages in `paths`
> +   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "dev" "man" ]; }
> +   *
> +   * Note that this means that if a package uses `out` as a secondary
> +   * output, you need to explicitly include it if you're interested in
> +   * its contents. For example, if you want the `openssl`s `out`

```suggestion
   * its contents. For example, if you want the `openssl`’s `out`
```
