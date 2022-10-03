From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVimPlugin: don't set rtp attribute
Date: Mon, 03 Oct 2022 07:35:39 +0000
Message-ID: <193529.rc985461562@nixpkgs.nixlore.dev>
In-Reply-To: <193529.patch.20f1b2d93f4e@nixpkgs.nixlore.dev>
References: <193529@nixpkgs.nixlore.dev> <193529.patch.20f1b2d93f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193529#discussion_r985461562
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/vimacs.nix b/pkgs/applications/editors/vim/vimacs.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>        --replace '-gvim}' '-@bin@/bin/vim -g}' \
>        --replace '--cmd "let g:VM_Enabled = 1"' \
>                  '--cmd "let g:VM_Enabled = 1" --cmd "set rtp^=@rtp@" ${vimacsExtraArgs}' \
> -      --replace @rtp@ ${vimPlugins.vimacs.rtp} \
> +      --replace @rtp@ ${vimPlugins.vimacs} \

@millerjason No I didn't verify, as I don't use it.

`vimPlugins.vimacs.rtp` and `vimPlugins.vimacs.outPath` were the same before https://github.com/NixOS/nixpkgs/commit/0dbca90d4129b6c4296b66899fd2750584b24c4f, and I was trying to go back to that with #192733. Since `rtp` and `outPath` are the same and this is the only place where `rtp` attribute was used, vimacs shouldn't be affected by this change.
