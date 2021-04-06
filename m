From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchzip: accept urls
Date: Tue, 06 Apr 2021 10:37:47 +0000
Message-ID: <118530.rc607735814@nixpkgs.nixlore.dev>
In-Reply-To: <118530.patch.9f78dd4a1cb4@nixpkgs.nixlore.dev>
References: <118530@nixpkgs.nixlore.dev> <118530.patch.9f78dd4a1cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118530#discussion_r607735814
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -5,16 +5,20 @@
> [...]
> +, urls ? []
>  , extraPostFetch ? ""
>  , name ? "source"
>  , ... } @ args:
>  
> -(fetchurl ({
> +(fetchurl (let
> +  # TODO: don't assume all basenames in urls are the same

I am not sure what is the actionable art of that TODO. 

I do not think it is a good idea to assert that; I think just considering the first URL to be the «main» one and using its basename is perfectly acceptable, no?
