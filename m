From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:36:17 +0000
Message-ID: <149731.rc765545272@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765331239@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765331239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765545272
X-GitHub-Login: layus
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

Not too sure about this one. The main reason that triggered this change is performance. As this runs on a lot of files and is supposed to fail when they are not ELFs calling patchelf on each may not be efficient. I have to test.
