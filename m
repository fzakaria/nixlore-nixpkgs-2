From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:47:25 +0000
Message-ID: <148186.rc761549591@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc761545610@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc761545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761549591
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

I guess `package` is not great, because it's not something with `meta.description` and all that good stuff, but in `types` it basically just means "something in the store", which is what the image is. That said, let's change it to `types.path` because we don't really need a "stringent" check anyway, as only this module will set it anyway.
