From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Mon, 18 Nov 2024 11:57:27 +0000
Message-ID: <237540.rc1846463189@nixpkgs.nixlore.dev>
In-Reply-To: <237540@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1846463189
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -357,6 +357,13 @@ with pkgs;
> [...]
>    mumps_par = callPackage ../by-name/mu/mumps/package.nix { mpiSupport = true; };
>  
> +  prism-model-checker-unwrapped = callPackage ../by-name/pr/prism-model-checker-unwrapped/package.nix {
> +      java = openjdk17;
> +      # makefile hardcodes gcc for darwin
> +      stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
> +  };
> +  prism-model-checker = callPackage ../by-name/pr/prism-model-checker/package.nix {java = openjdk17;};

```suggestion
  prism-model-checker = callPackage ../by-name/pr/prism-model-checker/package.nix { java = openjdk17; };
```
