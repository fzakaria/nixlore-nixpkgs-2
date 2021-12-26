From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sun, 26 Dec 2021 11:12:25 +0000
Message-ID: <149731.rc775227867@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775227867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,328 @@
> [...]
> +                    soname_cache[(path.name, arch)].append((resolved.parent, osabi))
> +
> +            except ELFError:
> +                # Not an ELF file in the right format
> +                pass
> +
> +
> +def findDependency(soname, soarch, soabi):

```suggestion
def findDependency(soname: str, soarch: str, soabi: str) -> Optional[str]:
```
