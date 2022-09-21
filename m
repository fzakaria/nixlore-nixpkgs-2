From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: switch to hash/vendorHash
Date: Wed, 21 Sep 2022 11:26:16 +0000
Message-ID: <192193.rc976387534@nixpkgs.nixlore.dev>
In-Reply-To: <192193.patch.803c2617ef15@nixpkgs.nixlore.dev>
References: <192193@nixpkgs.nixlore.dev> <192193.patch.803c2617ef15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192193#discussion_r976387534
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -17,8 +17,8 @@ let
>       , repo
>       , rev
>       , version
> -     , sha256
> -     , vendorSha256
> +     , hash
> +     , vendorHash

mkProvider is being used out of tree so we need to care about back-compat. Adding some assert that explain the rename is probably good enough.
