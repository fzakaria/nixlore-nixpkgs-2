From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entangle: init at 3.0
Date: Tue, 26 Oct 2021 21:24:11 +0000
Message-ID: <142887.rc736932799@nixpkgs.nixlore.dev>
In-Reply-To: <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
References: <142887@nixpkgs.nixlore.dev> <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142887#discussion_r736932799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/entangle/default.nix b/pkgs/applications/video/entangle/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  preBuild = ''
> +    patchShebangs "/build/source/build"
> +    patchShebangs "/build/source/build-aux"
> +    find /build/source -mindepth 1 -maxdepth 1 -type f -print0 |
> +    while IFS= read -r -d "" file; do
> +      patchShebangs "$file"
> +    done

```suggestion
    patchShebangs build build-aux
    patchShebangs .
```

/build is configurable IIRC and should not be hardcoded and we should already be in source.

The second command basically does what I suggested which is unnecessary and just takes time. Please list files or directories which need patching and be as precise as possible.
