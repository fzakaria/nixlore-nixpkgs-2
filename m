From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 17 Dec 2020 17:03:54 +0000
Message-ID: <97023.rc545251535@nixpkgs.nixlore.dev>
In-Reply-To: <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r545251535
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -841,14 +955,18 @@ rec {
> [...]
> -            "The option `${showOption f}' defined in ${showFiles opt.files} has been changed to `${showOption to}' that has a different type. Please read `${showOption to}' documentation and update your configuration accordingly."
> -        ) from);
> +        _module.checks =
> +          let warningMessages = map (f:
> +            let val = getAttrFromPath f config;
> +                opt = getAttrFromPath f options;
> +            in {
> +              ${showOption f} = lib.mkIf (val != "_mkMergedOptionModule") {

```suggestion
              ${"merged-" + showOption f} = lib.mkIf (val != "_mkMergedOptionModule") {
```
