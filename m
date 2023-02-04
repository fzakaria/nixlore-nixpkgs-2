From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Sat, 04 Feb 2023 13:45:09 +0000
Message-ID: <211855.rc1096538751@nixpkgs.nixlore.dev>
In-Reply-To: <211855.rc1096405070@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.rc1096405070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1096538751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -412,10 +413,24 @@ rec {
> [...]
> -          disabledKeys = map moduleKey disabled;
> +          moduleKey = file: m:
> +            if isString m && (builtins.substring 0 1 m != "/")
> +            then
> +              toString modulesPath + "/" + m
> +
> +            else if isPath m || isString m
> +            then toString m

I've added a test for this, refactoring the code a bit and rejecting ambiguities between `toString` and `.key`.

Also fyi that function will enter deprecation in summer.

```
  isCoercibleToString = lib.warnIf (lib.isInOldestRelease 2305)
    "lib.strings.isCoercibleToString is deprecated in favor of either isStringLike or isConvertibleWithToString. Only use the latter if it needs to return true for null, numbers, booleans and list of similarly coercibles."
    isConvertibleWithToString;

```
