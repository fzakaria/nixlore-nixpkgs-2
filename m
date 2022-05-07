From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings/toShellVars: handle derivations as strings
Date: Sat, 07 May 2022 12:27:56 +0000
Message-ID: <171946.rc867346887@nixpkgs.nixlore.dev>
In-Reply-To: <171946.patch.4d2ea62d8211@nixpkgs.nixlore.dev>
References: <171946@nixpkgs.nixlore.dev> <171946.patch.4d2ea62d8211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171946#discussion_r867346887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -356,7 +356,7 @@ rec {
>    */
>    toShellVar = name: value:
>      lib.throwIfNot (isValidPosixName name) "toShellVar: ${name} is not a valid shell variable name" (
> -    if isAttrs value then
> +    if isAttrs value && ! isCoercibleToString value then

Needs doc update, like

```diff
-     Supported value types are strings (mapped to regular variables), lists of strings
+     Supported value types are string (mapped to a regular variable), string-coercible attrset
+     (also mapped to a regular variable), list of string
```

EDIT: use singular to avoid ambiguity.
