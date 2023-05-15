From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 17:58:42 +0000
Message-ID: <231940.rc1194174187@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1194073143@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1194073143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1194174187
X-GitHub-Login: roberth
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

> * This can be turned into N+M by creating stable standards and using them instead.

flake-parts is such an interface.

> * flake-parts sould either be moved to the NixOS GitHub organization, or

I don't think that would help the project. Maintaining it is 95% maintaining a clean interface (as you alluded to), pushing back on things that don't belong in it. I wouldn't trust someone else to do that.
If for whatever reason the NixOS organization needs to take ownership of this project, it can be forked. Until then I would recommend them to delegate this work to me.

> * code can't easily be tested and documented without also involving flake-parts

I run CI for it asynchronously, twice a day and I'm happy to fix things as they come up. There's very little to integrate, so problems will be rare, based on my experience with other integrations. It's a very thin layer on top of the generic module after all.

Would you like to review the rest of the PR? I think it's been decently covered by John and Valentin, but the part about optional NixOS modules in the manual is still new, as is the `noLegacyPkgs` module.
