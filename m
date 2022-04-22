From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Fri, 22 Apr 2022 10:52:33 +0000
Message-ID: <168515.rc856095870@nixpkgs.nixlore.dev>
In-Reply-To: <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev> <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#discussion_r856095870
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -23,6 +21,18 @@ buildGoModule rec {
>      "-X helm.sh/helm/v3/internal/version.gitCommit=${gitCommit}"
>    ];
>  
> +  preCheck = ''
> +    # skipping version tests because they require dot git directory
> +    substituteInPlace cmd/helm/version_test.go \
> +      --replace "TestVersion" "SkipVersion"
> +    # skipping plugin tests

```suggestion
'' + lib.optionalString stdenv.isLinux ''
        # skipping plugin tests
```
If it does not error for Darwin, should skip for Linux only.
