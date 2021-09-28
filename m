From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Tue, 28 Sep 2021 15:24:23 +0000
Message-ID: <131205.rc717693823@nixpkgs.nixlore.dev>
In-Reply-To: <131205.patch.681758d41588@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev> <131205.patch.681758d41588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#discussion_r717693823
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -195,6 +195,30 @@ rec {
>      */
>    toYAML = {}@args: toJSON args;
>  
> +  withRecursion =
> +    args@{
> +      /* If this option is not null, `toPretty` will stop evaluating at a certain depth */

```suggestion
      /* If this option is not null, the given value will stop evaluating at a certain depth */
```
