From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:26:26 +0000
Message-ID: <210685.rc1089816587@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089816587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/julia2nix.nix b/pkgs/development/julia-modules/julia2nix.nix
> @@ -0,0 +1,8 @@
> +{ writeScriptBin
> +, julia
> +}:
> +
> +writeScriptBin "julia2nix"
> +  ''
> +  ${julia.withPackages (ps: with ps; [ ArgParse ])}/bin/julia -- ${./julia2nix.jl} "$@"
> +  ''

```suggestion
writeScriptBin "julia2nix" ''
  ${julia.withPackages (ps: with ps; [ ArgParse ])}/bin/julia -- ${./julia2nix.jl} "$@"
''
```
