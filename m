From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 00:26:52 +0000
Message-ID: <149731.rc765344317@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765344317
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +                try:
> +                    with openELF(os.path.join(root, file)) as elf:
> +                        osabi = getBinOsabi(elf)
> +                        arch = getBinArch(elf)
> +
> +                        if rpath := getRpathFromElfBinary(elf):
> +                            libDirs += rpath
> +                        #print("Caching", file, arch, lib, osabi)

```suggestion
```

It's probably better to use [`logging`](https://docs.python.org/3/library/logging.html) instead so that we can use different debug levels for tracing/debugging info like this.
