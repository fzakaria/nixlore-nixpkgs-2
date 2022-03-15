From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.16.3 -> 1.16.4
Date: Tue, 15 Mar 2022 21:12:33 +0000
Message-ID: <164171.rc827419842@nixpkgs.nixlore.dev>
In-Reply-To: <164171.rc827386557@nixpkgs.nixlore.dev>
References: <164171@nixpkgs.nixlore.dev> <164171.rc827386557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164171#discussion_r827419842
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -33,6 +34,12 @@ buildGoPackage rec {
>  
>    patches = [
>      ./static-root-path.patch
> +
> +    (fetchpatch {
> +      name = "go_1_18-support.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/go-gitea/gitea/pull/19100.patch";

Wouldn't `buildGoPackage` be affected when go default changes to 1_18 by default? Although I am happy to change this to be explicitly built by 1_17 instead.

As for backporting, I'd have to check if the patches cleanly apply to 1.15.x before saying one way or the other.

Let me remove this patch from this PR, so at least this update can make it in (as go_1_18 hasn't yet been updated to default).
