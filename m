From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 22 Aug 2023 00:41:30 +0000
Message-ID: <240498.rc1300786772@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1300786772
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -74,27 +72,52 @@ in
> [...]
> +    postPatchelf = ''
> +      mkdir -p "$out"
> +      for output in $outputs; do
> +        if [ "$output" = "out" ]; then
> +          continue
> +        fi
> +        ${lib.meta.getExe lndir} "''${!output}" "$out"
> +      done

```suggestion
    postPatchelf = ''
      mkdir -p "$out"
      ${lib.meta.getExe lndir} "$outputs/lib" "$out"
      ${lib.meta.getExe lndir} "$outputs/static" "$out"
      ${lib.meta.getExe lndir} "$outputs/dev" "$out"
```

the set of outputs is fixed in this derivation, so seems easier to just list them? (not sure if this code is exactly right, but you get the idea)
