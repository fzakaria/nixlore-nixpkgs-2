From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: add librsvg
Date: Fri, 28 Aug 2020 20:44:49 +0000
Message-ID: <96552.rc479526226@nixpkgs.nixlore.dev>
In-Reply-To: <96552.patch.963d12f3aeca@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev> <96552.patch.963d12f3aeca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552#discussion_r479526226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
> @@ -12,9 +12,16 @@ stdenv.mkDerivation {
>        --prefix PATH : "${neovim}/bin" \
>        --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
>    '' else ''
> +    gappsWrapperArgs+=(

Thumbnailers are probably not necessary. They would be used by `libgnome-desktop`, which this does not seem to depend on.
