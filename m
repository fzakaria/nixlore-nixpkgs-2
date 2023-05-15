From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 16:25:51 +0000
Message-ID: <231940.rc1194073143@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.fa1a58df165b@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.fa1a58df165b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1194073143
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -70,6 +84,66 @@
> [...]
> +      };
> +
> +      /*
> +        https://flake.parts
> +        Maintainer: @roberth
> +      */
> +      flakeModules = {
> +        pkgs = { flake-parts-lib, ... }: {

I'm skeptical to having third-party support code in Nixpkgs. In your [commit message](https://github.com/NixOS/nixpkgs/pull/231940/commits/0432b4e77318d820421f8cfaf55d0f237ad39e6a) you give arguments for this, but the only real reason given is:
>  This is in Nixpkgs, because it is consistent with the flake-parts
   architecture. Users of flake-parts are used to importing modules
   from various projects. When the same applies to nixpkgs, there's
   less to learn. Use something? Add an input, import the input, add
   some config. Want to know how/which inputs are used by
   flake-parts? Look at the imports.

I'll give some counter-arguments here for why I don't think it should be in Nixpkgs:
- This sets the precedent that third-parties can add support code to Nixpkgs, which could turn into an NxM problem of having N upstream repositories (Nixpkgs here) with M downstreams (flake-parts here) that need some support code in upstream. This can be turned into N+M by creating stable standards and using them instead.
  - To fix this, I think flake-parts sould either be moved to the NixOS GitHub organization, or some standard should be RFC'd that is then used by flake-parts. Of course the latter is going to be tricky because Flakes itself isn't even stable yet.
- This code can't easily be tested and documented without also involving flake-parts.
