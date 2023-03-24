From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gupnp_1_6: support cross compilation
Date: Fri, 24 Mar 2023 10:05:23 +0000
Message-ID: <221308.rc1147366986@nixpkgs.nixlore.dev>
In-Reply-To: <221308.rc1139619191@nixpkgs.nixlore.dev>
References: <221308@nixpkgs.nixlore.dev> <221308.rc1139619191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221308#discussion_r1147366986
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/1.6.nix b/pkgs/development/libraries/gupnp/1.6.nix
> @@ -46,8 +47,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dgtk_doc=true"
> -    "-Dintrospection=true"
> +    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> +    "-Dintrospection=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"

ok! i enabled introspection (required enabling it in the related gssdp package, too) and enabled docs. `gtk_doc` defaults to true, so just removed that flag altogether.

gnupnp & gssdp incorrectly specify `gi-docgen` as a _runtime_ dependency. i'll submit patches for that upstream when i get a moment this week: i'll either update this PR to change the `postPatch` commands to `fetchpatch`, or drop a comment here for future readers linking to those upstream PRs.
