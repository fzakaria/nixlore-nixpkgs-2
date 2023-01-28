From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:13:53 +0000
Message-ID: <210685.rc1089813986@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089813986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  pathsToLink = [ "/share/julia" ];
> +
> +  postBuild = ''
> +      makeWrapper ${julia}/bin/julia $out/bin/julia \
> +        --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
> +        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"
> +    '';

```suggestion
  postBuild = ''
    makeWrapper ${julia}/bin/julia $out/bin/julia \
      --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
      --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"
   '';
```
