From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sun, 26 Dec 2021 11:09:56 +0000
Message-ID: <149731.rc775227521@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775227521
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,328 @@
> [...]
> +                return tag.rpath.split(':')
> +
> +            break # There is only one dynamic section
> +
> +    return []
> +
> +
> +def get_arch(elf):

```suggestion
def get_arch(elf: ELFFile) -> str:
```
