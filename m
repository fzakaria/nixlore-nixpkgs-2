From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:39:28 +0000
Message-ID: <205190.rc1046416210@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1214354770@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1214354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046416210
X-GitHub-Login: fricklerhandwerk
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

```suggestion
  # Split and normalise a relative path into its components, skipping "." components.
  split = path:
```
There is nothing specific to subpaths left here. Since this function is internal we may as well use a short name.
