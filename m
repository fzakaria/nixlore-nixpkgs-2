From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 00:36:35 +0000
Message-ID: <149731.rc765348141@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765348141
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +def openELF(path):
> +    stream = open(path, "rb")
> +    try:
> +        elf = ELFFile(stream)
> +        elf.filename = path
> +        yield elf
> +    finally:
> +        stream.close()

```suggestion
    with path.open('rb'):
        yield ELFFile(stream)
```

We already have the file name in `path` in the outer scope, so IMHO there is no need to abuse the `ELFFile` object to pass it around. The latter could be pretty dangerous if one day `ELFFile` actually gets a `filename` attribute.
