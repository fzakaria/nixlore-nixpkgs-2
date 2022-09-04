From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 1.4.0 -> 1.4.2
Date: Sun, 04 Sep 2022 14:41:45 +0000
Message-ID: <189712.rc962325562@nixpkgs.nixlore.dev>
In-Reply-To: <189712.patch.e5244901b958@nixpkgs.nixlore.dev>
References: <189712@nixpkgs.nixlore.dev> <189712.patch.e5244901b958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189712#discussion_r962325562
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -37,11 +37,10 @@ stdenv.mkDerivation rec {
> [...]
> +    description = "A high performance drop-in replacement for existing Unix linkers";
>      homepage = "https://github.com/rui314/mold";
> -    license = lib.licenses.agpl3Plus;
> -    maintainers = with maintainers; [ nitsky ];
> -    platforms = platforms.unix;
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ azahi nitsky ];
>      # error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer

This can be addressed with

```
  NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-faligned-allocation";
```

but `autoPatchelfHook` also needs to be removed to allow it to build on darwin.
