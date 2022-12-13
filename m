From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 00:06:27 +0000
Message-ID: <205190.rc1046535344@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046431458@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046431458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046535344
X-GitHub-Login: roberth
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

> The value is included in the error message at the call site.

We wish.

> The value is included in the prefix:

Then this is not great

```nix
    if ! isString value then
      throw "${errorPrefix}:\n    Not a string"
```

```
error: cannot coerce a set to a string
```
