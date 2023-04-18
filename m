From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/stdenv/meta.chapter.md: explain difference between broken and badPlatforms
Date: Tue, 18 Apr 2023 11:08:54 +0000
Message-ID: <225272.rc1169871050@nixpkgs.nixlore.dev>
In-Reply-To: <225272.patch.75bbbbd39b15@nixpkgs.nixlore.dev>
References: <225272@nixpkgs.nixlore.dev> <225272.patch.75bbbbd39b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225272#discussion_r1169871050
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -182,7 +182,9 @@ meta.hydraPlatforms = [];
>  
>  ### `broken` {#var-meta-broken}
>  
> -If set to `true`, the package is marked as "broken", meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed. Such packages should be removed from Nixpkgs eventually unless they are fixed.
> +If set to `true`, the package is marked as "broken", meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed unless the environment variable `NIXPKGS_ALLOW_BROKEN` is set. Such unconditionally-broken packages should be removed from Nixpkgs eventually unless they are fixed.
> +
> +The value of this attribute can depend on a package's arguments, including `stdenv`.  This means that `broken` can be used to express constraints such as "does not cross compile" (`meta.broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)`) or "broken if all of a certain set of its dependencies are broken".  This makes `broken` strictly more powerful than `meta.badPlatforms`.  However `meta.availableOn` currently examines only `meta.platforms` and `meta.badPlatforms`, so `meta.broken` does not influence the default values for optional dependencies.

Please add links to definitions of those code tokens, otherwise one has to search for them manually, and that may simply fail.

Suggestion to make examples stand out better:

````suggestion
The value of this attribute can depend on a package's arguments, including `stdenv`. 
This means that `broken` can be used to express constraints, for example:

- Does not cross compile

  ```nix
   meta.broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)
  ```

- Broken if all of a certain set of its dependencies are broken

  ```nix
  meta.broken = lib.all (map (p: p.meta.broken) [ glibc musl ])
  ```

This makes `broken` strictly more powerful than `meta.badPlatforms`.
However `meta.availableOn` currently examines only `meta.platforms` and `meta.badPlatforms`, so `meta.broken` does not influence the default values for optional dependencies.
````
