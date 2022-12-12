From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 23:57:03 +0000
Message-ID: <205190.rc1046530908@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046416210@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046416210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046530908
X-GitHub-Login: infinisil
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

Oh neat. Also similarly: You can select text from a GitHub comment, then click "Quote Reply" and it will insert only the selected text as a quote.

This is an internal name anyways, we don't need to care about the name that much imo :)
