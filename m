From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 00:03:13 +0000
Message-ID: <205190.rc1046533749@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046416210@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046416210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046533749
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +    else if match "(.*/)?\\.\\.(/.*)?" value != null then
> +      # We don't support ".." components, see ./path.md
> +      throw "${errorPrefix}:\n    The string contains a `..` component, which is not allowed in subpaths"
> +    else true;
> +
> +  # Splits and normalises a subpath string into its components.
> +  # Errors for ".." components and doesn't include "." components
> +  splitSubpath = path: errorPrefix:

Yeah "Quote Reply" is also nice.

> internal

Is it a scandal if no-one knows?

I guess what I was going to say is that "relative" isn't quite right here.

> because we use `inherit (builtins) split`

We don't have to.

I guess the risk is someone might want to expose the function and then suddenly it's not internal anymore. Scandalous!
