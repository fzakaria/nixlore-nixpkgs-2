From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-backgrounds: fix cross compilation and set strictDeps
Date: Mon, 10 Jan 2022 02:06:22 +0000
Message-ID: <154092.rc780864333@nixpkgs.nixlore.dev>
In-Reply-To: <154092.rc780842496@nixpkgs.nixlore.dev>
References: <154092@nixpkgs.nixlore.dev> <154092.rc780842496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154092#discussion_r780864333
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/adapta-backgrounds/default.nix b/pkgs/data/misc/adapta-backgrounds/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "04hmbmzf97rsii8gpwy3wkljy5xhxmlsl34d63s6hfy05knclydj";
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkg-config glib ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +  buildInputs = [ glib ];

glib is a runtime dependency, as suggested by meson.
```
adapta-backgrounds-riscv64-unknown-linux-gnu> Run-time dependency glib-2.0 found: NO (tried pkgconfig)
adapta-backgrounds-riscv64-unknown-linux-gnu> meson.build:11:0: ERROR: Dependency "glib-2.0" not found, tried pkgconfig
```
