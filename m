From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Wed, 29 Jun 2022 09:15:07 +0000
Message-ID: <179522.rc909395465@nixpkgs.nixlore.dev>
In-Reply-To: <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r909395465
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -2,8 +2,12 @@
> [...]
>  , installShellFiles
> -, lima
> +, lima-unwrapped
>  , makeWrapper
> +, git
> +, perl
> +, qemu
> +, openssl

```suggestion
```

`git` can be removed once reverting the `postFetch` removal

---

`perl` doesn't seem used at all

---

`qemu` can be removed if grabbing the `binPath` from lima e.g.

`lima.pasthru.binpath` & `lima.pasthru.unwrapped`

also means colima could support `extraLimaPackages` and do `ourlima = lima.override { extraPackages = extraLimaPackages; }` and get `binpath` from `ourlima.pasthru.binpath`
or people can pass an already overriden `lima` in

---

`openssl` seems to just be for generating a shasum (as part of the `make build`) which we don't ever use, this can be removed once the `Makefile` is no-longer used in the `buildPhase`
