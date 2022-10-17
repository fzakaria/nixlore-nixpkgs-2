From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 09:29:04 +0000
Message-ID: <133537.rc996826997@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996826997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-ppds/default.nix b/pkgs/misc/cups/drivers/foomatic-db-ppds/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +let
> +  foomatic-db-packages = [ foomatic-db foomatic-db-nonfree ];
> +
> +  foomatic-db-combined = buildEnv {
> +    name = "foomatic-db-combined";
> +    paths = foomatic-db-packages;
> +    pathsToLink = [ "/share/foomatic" ];
> +    postBuild = ''

If we'll leave things as they are regarding this new package, I think it'd be nice to add a comment like this (assuming I understood what's going on correctly):

```suggestion
    # `foomatic-db-combined` is a nativeBuildInput of `foomatic-db-ppds`. Thanks to this
    # setup hook, our `foomatic-ppdfiles.pl` script knows where to find the database to
    # generate ppd files from.
```
