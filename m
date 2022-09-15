From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Thu, 15 Sep 2022 14:27:05 +0000
Message-ID: <191229.rc972059331@nixpkgs.nixlore.dev>
In-Reply-To: <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r972059331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -31,7 +31,11 @@ let
>    #
>    baseExtensions = self: lib.mapAttrs (_n: lib.recurseIntoAttrs)
>      {
> -      _1Password.op-vscode = buildVscodeMarketplaceExtension {
> +      _1Password = builtins.trace ''_1Password has been replaced with "1Password"'' self."1Password";
> +      _2gua = builtins.trace ''_2gua has been replaced with "2gua"'' self."2gua";
> +      _4ops = builtins.trace ''_4ops has been replaced with "4ops"'' self."4ops";

```suggestion
      _1Password = lib.trace ''_1Password has been replaced with "1Password"'' self."1Password";
      _2gua = lib.trace ''_2gua has been replaced with "2gua"'' self."2gua";
      _4ops = lib.trace ''_4ops has been replaced with "4ops"'' self."4ops";
```
lib.trace adds some extra stuff which we should use https://github.com/NixOS/nixpkgs/blob/master/lib/sources.nix#L110-L131
