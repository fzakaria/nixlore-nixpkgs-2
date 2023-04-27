From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:43:40 +0000
Message-ID: <228374.rc1178970770@nixpkgs.nixlore.dev>
In-Reply-To: <228374.rc1178955319@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.rc1178955319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178970770
X-GitHub-Login: alyssais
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

> causes `platform.config` to be `i686-unknown-uefi` which is rejected by `config.sub`:
> 
> ```
> $ /nix/store/ayj17jhbiqc1k043ld3nnb3xqs0p22sl-gnu-config-2023-01-21/config.sub i686-unknown-uefi
> Invalid configuration `i686-unknown-uefi': OS `uefi' not recognized
> ```

No it doesn't:

```
nix-repl> (lib.systems.elaborate "i686-windows").config
"i686-pc-windows-msvc"
```

config.sub won't recognise this either, but that's because GNU doesn't support the MSVC ABI, so there's no correct triple to use here.  This is correct for LLVM, which is what we actually use with these system definitions.

Are you just copying these comments from the other PR without checking whether they apply to this one?  It seems like you're arguing against things that this PR isn't trying to do…
