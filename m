From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 15:00:45 +0000
Message-ID: <167670.rc1052311529@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052311529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -309,6 +309,8 @@ with pkgs;
>  
>    buildMaven = callPackage ../build-support/build-maven.nix {};
>  
> +  buildIncremental = callPackage ../build-support/build-incremental.nix {};

I'm not sure about the term "incremental" being used. It's neat that this works, but it's not truly incremental as @roberth already explained. Using "incremental" sets the wrong expectations. Alternatives I can think of:
- Checkpointed builds
- Resumed builds
- Additive builds
