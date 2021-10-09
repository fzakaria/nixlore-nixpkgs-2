From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Sat, 09 Oct 2021 11:55:18 +0000
Message-ID: <141050.rc725478241@nixpkgs.nixlore.dev>
In-Reply-To: <141050.patch.2f5fcda32975@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.patch.2f5fcda32975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r725478241
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -872,7 +872,7 @@ rec {
>          # so they'll be excluded from the created images.
>          unnecessaryDrvs = [ baseJson overallClosure ];
>  
> -        conf = runCommand "${baseName}-conf.json"
> +        store_layers = runCommand "${baseName}-layers.json"

Could you write the layers file to a local directory instead of the store?

While derivations aren't super expensive, they do have a cost: setting up the build sandbox one more time, querying the substituters a couple more times, writing a bunch of store paths and collecting them.
It's not the end of the world, but let's keep it lean.
