From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: fix tests
Date: Thu, 07 Apr 2022 15:30:45 +0000
Message-ID: <167724.rc845275702@nixpkgs.nixlore.dev>
In-Reply-To: <167724.patch.64f335053207@nixpkgs.nixlore.dev>
References: <167724@nixpkgs.nixlore.dev> <167724.patch.64f335053207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167724#discussion_r845275702
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
> @@ -15,7 +15,16 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X main.GitSha=${src.rev}" ];
>  
> -  doCheck = false;
> +  nativeBuildInputs = [ python3 ];

If it's a `checkPhase`-only dependency, better to add it to `checkInputs` because semantics.
