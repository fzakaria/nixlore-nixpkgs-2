From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules.doRename: Don't define warning, even as undefined, if not warning.
Date: Tue, 01 Nov 2022 18:37:06 +0000
Message-ID: <198450.rc1010772822@nixpkgs.nixlore.dev>
In-Reply-To: <198450.patch.ad10d4fdef46@nixpkgs.nixlore.dev>
References: <198450@nixpkgs.nixlore.dev> <198450.patch.ad10d4fdef46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198450#discussion_r1010772822
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1135,10 +1135,10 @@ rec {
>          type = toType;
>        });
>        config = mkMerge [
> -        {
> -          warnings = optional (warn && fromOpt.isDefined)
> +        (optionalAttrs warn {
> +          warnings = optional fromOpt.isDefined

```suggestion
        (optionalAttrs (options?warnings) {
          warnings = optional (warn && fromOpt.isDefined)
```

This may be a little paranoid, but this way we don't make the top level value strict in `warn`.
The `options` attrset is computed before the `config`, so this is safe.
