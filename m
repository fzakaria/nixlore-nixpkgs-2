From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:41:41 +0000
Message-ID: <149731.rc765549298@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765342794@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765549298
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    fileArch = getBinArch(elf)
> +    fileOsabi = getBinOsabi(elf)
> +    rpath = []
> +
> +    if interpreterArch != fileArch:
> +        # Our target architecture is different than this file's architecture, so skip it.
> +        print("skipping {} because its architecture ({}) differs from target ({})"
> +            .format(elf.filename, fileArch, interpreterArch))

Oh, new python style ! I did not use python enough for a while :-)
