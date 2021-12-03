From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Fri, 03 Dec 2021 00:13:41 +0000
Message-ID: <148186.rc761559727@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc761545610@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc761545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761559727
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

Looks decent.
Next step is to validate and test it. Seems like the existing `make-disk-image.nix` calls cannot simply be replaced because that could cause conflicts when multiple such modules are used. I initially assumed you were writing this for a completely new use case where that is not an issue. If your goal is to replace those calls, we'll have to use more complicated techniques.
If the goal is to keep it simple for a new use case, perhaps you could take inspiration from `nixos/tests/image-contents.nix` although that's using `makeEc2Test`, which it probably doesn't need (much).
Otherwise, refactoring is necessary, but let's wait for a blog post I'm writing about that topic.
