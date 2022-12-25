From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splice.nix: add convenience functions
Date: Sun, 25 Dec 2022 08:12:59 +0000
Message-ID: <207652.rc1056916047@nixpkgs.nixlore.dev>
In-Reply-To: <207652.rc1056915134@nixpkgs.nixlore.dev>
References: <207652@nixpkgs.nixlore.dev> <207652.rc1056915134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207652#discussion_r1056916047
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -120,12 +140,28 @@ in
> [...]
>  
>    callPackages = lib.callPackagesWith splicedPackagesWithXorg;
>  
>    newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
>  
> +  makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
> +
> +  topProjectedSpliced = attr:

``topSplices``, ``topProjectedSplices`` or ``projectedSplices``?
I'm not sure ``top`` really needs to be there.
Maybe even ``topSplicedScope``.
