From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 08 Dec 2021 23:51:56 +0000
Message-ID: <149731.rc765331239@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765331239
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

Since we're going to execute `patchelf` with `--print-rpath` it's probably better for consistency to also rely on `patchelf`'s `--print-rpath` and `--print-needed` instead of `elftools` because a different implementation might have different behaviour and not necessarily lead to the inverse of `--print-rpath` of `patchelf`.
