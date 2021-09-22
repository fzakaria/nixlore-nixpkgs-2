From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 10:24:57 +0000
Message-ID: <138080.rc713804265@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713611834@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713611834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713804265
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -1,9 +1,18 @@
>  { callPackage
> -, doCheck ? true
> +, ...
>  }:
>  
> +let
> +  source = callPackage ./source.nix { };

I'm still ~fumbling for/towards a workflow that is easy to manage for local/out-of-nixpkgs work and in-tree (i.e., I would like to eventually fully automate updating the nixpkgs copy, but for now I manually diff and port changes). 

`source.nix` differs in the resholve repo to aid local development, so I'm just ~abstracting that perpetual source of difference  out of default.nix to make it easier to compare the nixpkgs/resholve copies.
