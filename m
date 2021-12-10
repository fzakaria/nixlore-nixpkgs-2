From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Fri, 10 Dec 2021 05:35:10 +0000
Message-ID: <149731.rc766349664@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765331239@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765331239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r766349664
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    if section := elf.get_section_by_name('.dynamic'):
> +        for tag in section.iter_tags('DT_RUNPATH'):
> +            return tag.runpath.split(':')
> +
> +        for tag in section.iter_tags('DT_RPATH'):
> +            return tag.rpath.split(':')
> +
> +    return []

:+1: Let me know the results. Also, we could use [multiprocessing](https://docs.python.org/3/library/multiprocessing.html) or even [asyncio](https://docs.python.org/3/library/asyncio-subprocess.html#asyncio.create_subprocess_exec) for submitting the invocations into a worker pool if it's necessary.
