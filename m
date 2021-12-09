From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:47:40 +0000
Message-ID: <149731.rc765554034@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765351252@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765351252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765554034
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    populateCache(pathsToPatch, recurse);
> +    populateCache(libDirs);
> +
> +    missingDeps = {}
> +    failed = False
> +    for path in walk(pathsToPatch, recurse):
> +        try:
> +            with openELF(path) as elf:

:+1:
