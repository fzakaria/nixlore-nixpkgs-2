From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: enable flake usage
Date: Tue, 14 Sep 2021 12:20:26 +0000
Message-ID: <137612.rc708210351@nixpkgs.nixlore.dev>
In-Reply-To: <137612.patch.a371a6a5a9bd@nixpkgs.nixlore.dev>
References: <137612@nixpkgs.nixlore.dev> <137612.patch.a371a6a5a9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137612#discussion_r708210351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6676,6 +6676,7 @@ with pkgs;
>  
>    meilisearch = callPackage ../servers/search/meilisearch {
>      inherit (darwin.apple_sdk.frameworks) Security;
> +    inherit pkgs;

pkgs shouldn't really be inherited ever. Can we just inherit what is needed instead or use callPackage?
