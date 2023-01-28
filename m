From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:05:36 +0000
Message-ID: <210685.rc1089813024@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089813024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +      runScript = "${julia}/bin/julia";
> +
> +      passthru = {
> +        inherit juliaPackages withPackages;
> +        julia-unwrapped = julia;
> +        version = julia.version;
> +        meta = julia.meta;

```suggestion
        inherit (julia) meta version;
```
