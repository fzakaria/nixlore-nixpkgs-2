From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Tue, 15 Feb 2022 08:24:56 +0000
Message-ID: <160115.rc806566418@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r806566418
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -95,13 +104,13 @@ let
> [...]
>  
> -  buildIdea = { name, version, src, license, description, wmClass, ... }:
> +  buildIdea = { name, version, src, license, description, wmClass, product, ... }:
>      (mkJetBrainsProduct {
> -      inherit name version src wmClass jdk;
> -      product = "IDEA";
> +      inherit name version src wmClass jdk product;
> +      productShort = "IDEA";

`product` was changed to be the full product name ("IntelliJ IDEA" or "IntelliJ IDEA CE"). This also matches the `*.app` file name on macOS. I _think_ this is still an ok value for `product` on Linux.

Still need to keep the short version of the product name ("IDEA") which is used for things like file paths and is the same between different editions.
