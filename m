From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Sat, 09 Oct 2021 21:23:06 +0000
Message-ID: <141050.rc725538639@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc725478241@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc725478241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r725538639
X-GitHub-Login: koenw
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

Thanks, I'm new to Nix and didn't really consider the cost of the derivation so thanks for pointing that out :) I've changed it to not store the layers file in the store anymore.
