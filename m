From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-colorschemes: add overlay to address hash issue
Date: Tue, 15 Mar 2022 18:22:40 +0000
Message-ID: <157622.rc827287846@nixpkgs.nixlore.dev>
In-Reply-To: <157622.rc826588664@nixpkgs.nixlore.dev>
References: <157622@nixpkgs.nixlore.dev> <157622.rc826588664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157622#discussion_r827287846
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -846,6 +846,16 @@ self: super: {
>      dependencies = with self; [ vim-maktaba ];
>    });
>  
> +  # Due to case-sensitivety issues, the hash differs on Darwin systems, see:
> +  # https://github.com/NixOS/nixpkgs/issues/157609
> +  vim-colorschemes = super.vim-colorschemes.overrideAttrs (old: {
> +    src = old.src.overrideAttrs (srcOld: {
> +      postFetch = srcOld.postFetch + lib.optionalString (!stdenv.isDarwin) ''

@jonringer, I updated the PR with the change you suggested.

I initially thought the same thing about the hash, however, the current hash in `nixpkgs` is based off the source being downloaded on a `darwin` system. Given the override does nothing on `darwin` systems, the hash is the same. When I was testing this to ensure the hashes were the same on both systems I set the `sha265` hash for the `vim-colorschemes` source to `""` in `generated.nix`, to see what hashes Nix expected on each system.

On my Mac:
```
error: hash mismatch in fixed-output derivation '/nix/store/6yy77dsf8j3dmsia15w1xmbmxh2w1742-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-5Y29LUC1cddrX/mwLQoMTWxRcvXHYrgRo+s5IKRx+k4=
```

On my NixOS machine:
```
error: hash mismatch in fixed-output derivation '/nix/store/7hzr62y9l08j1c37flskx890p0h489dk-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-5Y29LUC1cddrX/mwLQoMTWxRcvXHYrgRo+s5IKRx+k4=
```

The expected hash is the same as the current hash in `generated.nix`:
```console
❯ nix hash to-sri --type sha256 0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5
sha256-5Y29LUC1cddrX/mwLQoMTWxRcvXHYrgRo+s5IKRx+k4=
```
