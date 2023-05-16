From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 16 May 2023 23:11:04 +0000
Message-ID: <210423.rc1195770439@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1195770439
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +174,104 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    removePrefix /foo /foo
> +    => "./."
> +    removePrefix /foo/bar /foo
> +    => <error>
> +    removePrefix /. /foo
> +    => "./foo"
> +  */
> +  removePrefix =

I'd like to just rethink this a little bit. While working on https://github.com/NixOS/nixpkgs/pull/222981 I realized the frequent need to operate over the components of a subpath. This function as implemented here however returns the subpath as a string, which would then have to be parsed into a list of components again, which is a bit wasteful.

So I'm tilting towards an API like this:
- `lib.path.components.removePrefix /foo /foo/bar -> [ "bar" ]`
- `lib.path.components.toSubpath [ "bar" ] -> "./bar"`
- `lib.path.components.fromSubpath "./bar" -> [ "bar" ]`
- `lib.path.parts.deconstruct /foo -> { root = /; components = [ "foo" ]; }`

Needs more thought, so I don't consider this PR ready to merge anymore
