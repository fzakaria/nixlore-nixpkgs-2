From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] WIP: GCC with separated runtime libraries
Date: Thu, 05 Aug 2021 14:32:40 +0000
Message-ID: <132343.rc683510883@nixpkgs.nixlore.dev>
In-Reply-To: <132343.patch.eafee3fb2b4f@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev> <132343.patch.eafee3fb2b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343#discussion_r683510883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  gcc_libs_meta = gcc_meta // {
> +    license     = lib.licenses.lgpl3Plus;
> +    platforms   = lib.platforms.all;
> +  };
> +  gcc_tools_meta = gcc_meta // {
> +    license     = lib.licenses.gpl3Plus;
> +    platforms   = lib.platforms.unix;
> +  };

```suggestion
  gcc_libs_meta = gcc_meta // {
    license     = licenses.lgpl3Plus;
    platforms   = platforms.all;
  };
  gcc_tools_meta = gcc_meta // with lib; {
    license     = licenses.gpl3Plus;
    platforms   = platforms.unix;
  };
```
