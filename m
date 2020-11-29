From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: icon support (GDK_PIXBUF_MODULE_FILE)
Date: Sun, 29 Nov 2020 03:26:49 +0000
Message-ID: <93706.rc532148914@nixpkgs.nixlore.dev>
In-Reply-To: <93706.patch.26f0d6120cb1@nixpkgs.nixlore.dev>
References: <93706@nixpkgs.nixlore.dev> <93706.patch.26f0d6120cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93706#discussion_r532148914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
> @@ -14,6 +14,7 @@ stdenv.mkDerivation {
>    '' else ''
>      makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
>        --prefix PATH : "${neovim}/bin" \
> +      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \

Please do not hardcode versions. This will likely cause break in future updates.
