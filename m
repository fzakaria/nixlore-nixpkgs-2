From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:27:12 +0000
Message-ID: <228374.rc1178955319@nixpkgs.nixlore.dev>
In-Reply-To: <228374.r1403713499@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.r1403713499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178955319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -221,6 +221,32 @@ rec {
> [...]
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # See: https://github.com/rust-lang/rust/pull/56769/files#r241916113
> +  i686-uefi = {
> +    system = "x86_64-windows";

(Edit: ~This causes `platform.config` to be `i686-unknown-uefi` which is rejected by `config.sub`~)

Please:

```suggestion
    config = "x86_64-w64-mingw32";
```

This is the `gnu-config` triple for this platform.   Please use it.  See https://github.com/NixOS/nixpkgs/pull/226145#pullrequestreview-1403683064
