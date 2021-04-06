From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchzip: accept urls
Date: Tue, 06 Apr 2021 10:45:48 +0000
Message-ID: <118530.rc607740651@nixpkgs.nixlore.dev>
In-Reply-To: <118530.rc607735814@nixpkgs.nixlore.dev>
References: <118530@nixpkgs.nixlore.dev> <118530.rc607735814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118530#discussion_r607740651
X-GitHub-Login: SuperSandro2000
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

After taking a second look this should be fine because we only use the name to copy files to, not from.
