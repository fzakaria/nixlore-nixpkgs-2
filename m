From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 23:49:13 +0000
Message-ID: <110405.rc564120191@nixpkgs.nixlore.dev>
In-Reply-To: <110405.patch.d96a69c9639b@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.patch.d96a69c9639b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r564120191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19397,6 +19397,10 @@ in
>  
>    musl = callPackage ../os-specific/linux/musl { };
>  
> +  musl-fts = callPackage ../os-specific/linux/musl-fts { };
> +  musl-obstack = callPackage ../os-specific/linux/musl-obstack { };
> +  obstack = if stdenv.hostPlatform.isMusl then musl-obstack else null;

```suggestion
  musl-fts = callPackage ../os-specific/linux/musl-fts { };

  musl-obstack = callPackage ../os-specific/linux/musl-obstack { };
```

We can't default a package to null conditionally because it usually breaks eval in some form. I would suggest we just input musl-obstack into elfutilsdirectly.
