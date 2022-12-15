From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:21:33 +0000
Message-ID: <205190.rc1049462902@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.63dd6d20db8a@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.63dd6d20db8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049462902
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +          The given string "${value}" starts with a `/`, representing an absolute path''
> +    # We don't support ".." components, see ./path.md#parent-directory
> +    else if match "(.*/)?\\.\\.(/.*)?" value != null then throw ''
> +      ${errorPrefix}:
> +          The given string "${value}" contains a `..` component, which is not allowed in subpaths''
> +    else true;
> +
> +  # Splits and normalises a subpath string into its components.

```suggestion
  # Splits and normalises a relative path string into its components.
```
