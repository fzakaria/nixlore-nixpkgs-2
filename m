From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 22:07:12 +0000
Message-ID: <119922.rc618768483@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618761024@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618761024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618768483
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -89,14 +109,14 @@ let
> [...]
> +    nativeBuildInputs = with buildPackages.netbsd; [ bsdSetupHook ];
>  
>      skipIncludesPhase = true;
>  
>      postPatch = ''
>        patchShebangs configure
> -      ${make.postPatch}
> +      ${netbsd.make.postPatch}

Oh dear... yes these should all be `self.`.
