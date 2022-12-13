From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 00:00:52 +0000
Message-ID: <205190.rc1046532717@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046416210@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046416210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046532717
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

> because we use inherit (builtins) split and use it in this function

You can rename the import to `splitString`! Okay, this is getting into a level of detail that suggests the implementation is good enough.
