From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 14:26:56 +0000
Message-ID: <124866.rc641944974@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641944974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -20,12 +20,14 @@
> [...]
> -
>      in
>      {
>        lib = lib.extend (final: prev: {
> +        inherit (import ./lib/flake-utils.nix {
> +          nixpkgs = self;
> +          inherit systems;
> +        }) eachSystem eachDefaultSystem;

I would suggest `for` instead of `each`. It's the closest thing we have to a standard name for `flip map`.

It matches Haskell's `for = flip traverse` except no monad. It's also close to C-style languages' `for` keyword which is appropriate here.
I can't think of similar connections for `each`.
