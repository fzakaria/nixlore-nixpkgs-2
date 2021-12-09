From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 00:25:14 +0000
Message-ID: <149731.rc765343644@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765343644
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    if interpreterArch != fileArch:
> +        # Our target architecture is different than this file's architecture, so skip it.
> +        print("skipping {} because its architecture ({}) differs from target ({})"
> +            .format(elf.filename, fileArch, interpreterArch))
> +        return
> +    elif not areBinOsabisCompatible(interpreterOsabi, fileOsabi):
> +        print("skipping {} because its OS ABI ({}) is not compatible with target ({})"
> +            .format(elf.filename, fileOsabi, interpreterOsabi))

```suggestion
        print(f"skipping {elf.filename} because its OS ABI ({fileOsabi}) is not"
              f" compatible with target ({interpreterOsabi})")
```
