From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 14 Jan 2023 12:03:43 +0000
Message-ID: <210685.rc1070256469@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070256469
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
> @@ -0,0 +1,60 @@
> [...]
> +        dependencies = packages':
> +          unique (flatten (catAttrs "requiredJuliaPackages" packages')
> +                  ++ (foldr (p: a: a ++ (dependencies p.requiredJuliaPackages)) [] (filter hasJuliaPackage  packages')));
> +      in unique packages ++ (dependencies packages);
> +
> +    computeJuliaDepotPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/shared/julia") jpkgs;
> +    computeJuliaLoadPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/share/julia/packages") jpkgs;
> +    computeJuliaArtifacts = jpkgs: lib.filter (p: p ? isJuliaArtifact && p.isJuliaArtifact == true) jpkgs;

`(p: p.isJuliaArtifact or false)`
