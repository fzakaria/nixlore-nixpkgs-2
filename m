From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 22:43:13 +0000
Message-ID: <237439.rc1227313024@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1227313024
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -230,185 +230,43 @@ There are a few naming guidelines:
> [...]
> -### Hierarchy {#sec-hierarchy}
> +### New top-level package hierarchy {#sec-named-hierarchy}
>  
> -Each package should be stored in its own directory somewhere in the `pkgs/` tree, i.e. in `pkgs/category/subcategory/.../pkgname`. Below are some rules for picking the right category for a package. Many packages fall under several categories; what matters is the _primary_ purpose of a package. For example, the `libxml2` package builds both a library and some tools; but it’s a library foremost, so it goes under `pkgs/development/libraries`.
> +New top-level packages may be declared in a `package.nix` file in a corresponding `pkgs/unit/$prefix/$name` directory, where `$name` is the attribute name the package should be exposed as, and `$prefix` is the lowercased two-letter prefix of the package name.
> +The `package.nix` file must be a function taking other top-level attributes or configuration flags as arguments, and returning a derivation.
> +Arbitrary other files may be created in the directory if desired.
> +Package files declared in this way are automatically called with `callPackage` and added to the top-level package set at `pkgs.$name`.

Maybe move the libfoo example up here, to interleave examples and description.
