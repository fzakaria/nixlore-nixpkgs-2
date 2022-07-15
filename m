From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: Patch and run perl tests
Date: Fri, 15 Jul 2022 20:25:32 +0000
Message-ID: <181623.rc922494392@nixpkgs.nixlore.dev>
In-Reply-To: <181623.patch.35d79c7666dd@nixpkgs.nixlore.dev>
References: <181623@nixpkgs.nixlore.dev> <181623.patch.35d79c7666dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181623#discussion_r922494392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -14,8 +14,10 @@ perlPackages.buildPerlPackage rec {
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
> -  # checkInputs = [ perl534Packages.TestPerlCritic perl534Packages.TestPod perl534Packages.TestPodCoverage ];
> -  doCheck = false;  # Missing package for https://github.com/genio/test-spelling to run tests
> +
> +  checkInputs = [ perlPackages.TestPerlCritic perlPackages.TestPod perlPackages.TestPodCoverage ];
> +  # Linting and formatting checks are of no interest for us.
> +  preCheck = "rm -f t/93_pod_spell.t";

```suggestion
  preCheck = ''
    rm -f t/93_pod_spell.t
  '';
```
