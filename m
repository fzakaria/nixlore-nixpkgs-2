From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 17 Dec 2020 17:03:16 +0000
Message-ID: <97023.rc545251094@nixpkgs.nixlore.dev>
In-Reply-To: <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r545251094
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -773,14 +886,15 @@ rec {
> [...]
>          apply = x: throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
>        });
> -      config.assertions =
> -        let opt = getAttrFromPath optionName options; in [{
> -          assertion = !opt.isDefined;
> +      config._module.checks =
> +        let opt = getAttrFromPath optionName options; in {
> +        ${showOption optionName} = lib.mkIf opt.isDefined {

```suggestion
        ${"removed-" + showOption optionName} = lib.mkIf opt.isDefined {
```

Avoid a bad, unexpected error message in case someone named a domain specific check the same as an option they're removing.
