From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.16.3 -> 1.16.4
Date: Tue, 15 Mar 2022 20:32:42 +0000
Message-ID: <164171.rc827386557@nixpkgs.nixlore.dev>
In-Reply-To: <164171.patch.a7262905c42c@nixpkgs.nixlore.dev>
References: <164171@nixpkgs.nixlore.dev> <164171.patch.a7262905c42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164171#discussion_r827386557
X-GitHub-Login: Ma27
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

Do we really need this? AFAICS `buildGoPackage` still uses Go 1.17. Also, if you add patches like this, please use URLs pointing to commit hashes rather than PRs, if a new change is pushed to that PR, the hash becomes invalid.

Btw, IIRC we have gitea 1.15 on 21.11, do you think we should just backport 1.16 (despite potential breaking changes) or do you think it's feasible to only backport the relevant patches?
