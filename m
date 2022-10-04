From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Tue, 04 Oct 2022 22:58:03 +0000
Message-ID: <191229.rc987395815@nixpkgs.nixlore.dev>
In-Reply-To: <191229.rc986133613@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.rc986133613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r987395815
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -31,7 +31,11 @@ let
>    #
>    baseExtensions = self: lib.mapAttrs (_n: lib.recurseIntoAttrs)
>      {
> -      _1Password.op-vscode = buildVscodeMarketplaceExtension {
> +      _1Password = lib.trace ''_1Password has been replaced with "1Password"'' self."1Password";
> +      _2gua = lib.trace ''_2gua has been replaced with "2gua"'' self."2gua";
> +      _4ops = lib.trace ''_4ops has been replaced with "4ops"'' self."4ops";

Done!
