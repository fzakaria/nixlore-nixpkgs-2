From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.16.3 -> 1.16.4
Date: Tue, 15 Mar 2022 22:38:51 +0000
Message-ID: <164171.rc827472304@nixpkgs.nixlore.dev>
In-Reply-To: <164171.rc827386557@nixpkgs.nixlore.dev>
References: <164171@nixpkgs.nixlore.dev> <164171.rc827386557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164171#discussion_r827472304
X-GitHub-Login: kolaente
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

You could also use `buildGo117Package` (not sure about the correct name)
