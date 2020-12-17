From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 17 Dec 2020 17:04:38 +0000
Message-ID: <97023.rc545252034@nixpkgs.nixlore.dev>
In-Reply-To: <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r545252034
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -907,8 +1025,10 @@ rec {
>        });
>        config = mkMerge [
>          {
> -          warnings = optional (warn && fromOpt.isDefined)
> -            "The option `${showOption from}' defined in ${showFiles fromOpt.files} has been renamed to `${showOption to}'.";
> +          _module.checks.${showOption from} = mkIf (warn && fromOpt.isDefined) {

```suggestion
          _module.checks.${"renamed-" + showOption from} = mkIf (warn && fromOpt.isDefined) {
```
same
