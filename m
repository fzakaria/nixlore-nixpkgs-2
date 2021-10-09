From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Sat, 09 Oct 2021 21:37:10 +0000
Message-ID: <141050.rc725539967@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc725478241@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc725478241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r725539967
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

In some areas having many derivations is worth the cost. For instance, each generated config file in NixOS tends to be its own derivation. There it's quite useful because simple derivations are easy to work with in this context and they serve to isolate unrelated config generation code.
