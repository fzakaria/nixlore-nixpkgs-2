From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:45:24 +0000
Message-ID: <218870.rc1123411163@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123366265@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123366265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123411163
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
> @@ -0,0 +1,321 @@
> [...]
> +Slashy (secondary) systems should not exist in their own packages! Instead, they
> +should be included in the parent package as an extra entry in the `systems`
> +argument to the `build-asdf-system`/`buildASDFSystem` functions.
> +
> +The reason is that ASDF searches for a secondary system in the `.asd` of the
> +parent package. Thus, having them separate would cause either one of them not to
> +load cleanly, because one will contains FASLs of itself but not the other, and
> +vice versa.

Well, if we have no generic advice to offer, we could add after the example 
«
Note that sometimes the slashy systems might not only have more dependencies than the main one, but create a circular dependency between `.asd` files. Unfortunately, in this case an adhoc solution becomes necessary.
»
