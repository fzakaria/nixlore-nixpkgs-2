From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Fri, 17 Mar 2023 19:16:17 +0000
Message-ID: <187919.rc1140618732@nixpkgs.nixlore.dev>
In-Reply-To: <187919.rc1138223070@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.rc1138223070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1140618732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -642,7 +642,228 @@ buildPythonPackage rec {
>  }
>  ```
>  
> -## Setting Up `nix-shell` {#setting-up-nix-shell}
> +## `buildRustCrate`: Compiling Rust crates using Nix instead of Cargo {#compiling-rust-crates-using-nix-instead-of-cargo}

I think this amounts to "XYZ won't work if it has bugs", which you could say about any piece of software, including Nix.  Of the four restrictions on that page, one is believed-to-be-resolved and one is actually a Nix limitation:

* A crate will only have access to its own source directory during build time

How will we remember to delete this paragraph when the three remaining outstanding issues are resolved?

I think anybody considering using `crate2nix` is going to read the `crate2nix` documentation anyways.

Another alternative would be to simply remove all the `crate2nix` references since it isn't part of nixpkgs.  But `buildRustCrate` is.
