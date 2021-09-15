From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: enable flake usage
Date: Wed, 15 Sep 2021 00:44:18 +0000
Message-ID: <137612.rc708754553@nixpkgs.nixlore.dev>
In-Reply-To: <137612.rc708210351@nixpkgs.nixlore.dev>
References: <137612@nixpkgs.nixlore.dev> <137612.rc708210351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137612#discussion_r708754553
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6676,6 +6676,7 @@ with pkgs;
>  
>    meilisearch = callPackage ../servers/search/meilisearch {
>      inherit (darwin.apple_sdk.frameworks) Security;
> +    inherit pkgs;

I did this because crate2nix uses pkgs as an argument.
Do you mean to say that in this case, the solution should be
```
pkgs = { inherit buildRustPackage ... ; };
```
having a look at everything that crate2nix needs and put them there.
(I don't know how long that list is yet, I don't mind having a look)
