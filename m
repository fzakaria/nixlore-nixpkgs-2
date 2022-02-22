From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Tue, 22 Feb 2022 14:56:40 +0000
Message-ID: <160489.rc812034551@nixpkgs.nixlore.dev>
In-Reply-To: <160489.patch.665344f14839@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev> <160489.patch.665344f14839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#discussion_r812034551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -63,6 +63,17 @@ merging is handled.
> [...]
> +:   A type which doesn't do any checking, merging or nested evaluation. It
> +    accepts a single arbitrary value that is not recursed into, making it
> +    useful for values coming from outside the module system, such as package
> +    sets or arbitrary data. Options of this type are still evaluated according
> +    to priorities and conditionals, so `mkForce`, `mkIf` and co. still work on
> +    the option value itself, but not for any value nested within it. This type
> +    should only be used when checking, merging and nested evaluation are not
> +    desirable.

@roberth Does this sound good?
