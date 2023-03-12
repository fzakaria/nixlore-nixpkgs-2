From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Sun, 12 Mar 2023 22:36:01 +0000
Message-ID: <217707.rc1133334556@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.023212ced577@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.023212ced577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1133334556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
> @@ -0,0 +1,894 @@
> [...]
> +    makeFlags = defaultMakeFlags ++ [ "BINDIR=$(out)/libexec" "CLIBOBJ=${self.libc}/lib" ];
> +    extraPaths = with self; [ libc.src ] ++ libc.extraPaths;
> +  };
> +
> +  _mainLibcExtraPaths = with self; [
> +      i18n_module.src sys.src
> +      ld_elf_so.src libpthread.src libm.src libresolv.src
> +      librpcsvc.src libutil.src librt.src libcrypt.src

```suggestion
    i18n_module.src sys.src
    ld_elf_so.src libpthread.src libm.src libresolv.src
    librpcsvc.src libutil.src librt.src libcrypt.src
```
