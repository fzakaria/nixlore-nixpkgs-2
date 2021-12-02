From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:38:06 +0000
Message-ID: <148186.rc761545610@nixpkgs.nixlore.dev>
In-Reply-To: <148186.patch.a5f07c52e301@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.patch.a5f07c52e301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761545610
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/make-image.nix b/nixos/modules/virtualisation/make-image.nix
> @@ -0,0 +1,81 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.virtualisation.image;
> +in
> +{
> +  options = {
> +    virtualisation.image = {

In response to https://github.com/NixOS/nixpkgs/pull/148186/files#r761543750

```suggestion
    virtualisation.image = {
      file = mkOption {
        readOnly = true;
        type = types.package;
        description = ''
          The generated image derivation, for use by other modules and expressions.
        '';
      };
```

something like that.

Ignore the first line non-change. GitHub is weird when it comes to suggesting additions.
