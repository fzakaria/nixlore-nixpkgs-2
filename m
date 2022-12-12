From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 23:16:02 +0000
Message-ID: <205190.rc1046484319@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046431458@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046431458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046484319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +      throw "${errorPrefix}:\n    Not a string"
> +    else if value == "" then
> +      throw "${errorPrefix}:\n    The string is empty"
> +    else if substring 0 1 value == "/" then
> +      throw "${errorPrefix}:\n    The string is an absolute path because it starts with `/`"
> +    else if match "(.*/)?\\.\\.(/.*)?" value != null then
> +      # We don't support ".." components, see ./path.md
> +      throw "${errorPrefix}:\n    The string contains a `..` component, which is not allowed in subpaths"

Haha damn, I'd rather not because it's really not clear how much it indents like this, but this is interesting.

We could do this though:

```nix
    if ! isString value then throw ''
      ${errorPrefix}:
          Not a string''
    else if value == "" then throw ''
      ${errorPrefix}:
          The string is empty''
    else if substring 0 1 value == "/" then throw ''
      ${errorPrefix}:
          The string is an absolute path because it starts with `/`''
    # We don't support ".." components, see ./path.md
    else if match "(.*/)?\\.\\.(/.*)?" value != null then throw ''
      ${errorPrefix}:
          The string contains a `..` component, which is not allowed in subpaths''
```
