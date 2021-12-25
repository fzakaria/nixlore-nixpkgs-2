From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sat, 25 Dec 2021 00:01:52 +0000
Message-ID: <149731.rc775090803@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775090803
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,332 @@
> [...]
> +
> +def get_osabi(elf):
> +    return elf.header["e_ident"]["EI_OSABI"]
> +
> +
> +# Tests whether two OS ABIs are compatible, taking into account the
> +# generally accepted compatibility of SVR4 ABI with other ABIs.
> +def osabi_are_compatible(wanted, got):

```suggestion
def osabi_are_compatible(wanted, got):
    """
    Tests whether two OS ABIs are compatible, taking into account the
    generally accepted compatibility of SVR4 ABI with other ABIs.
    """
```
