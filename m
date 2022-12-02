From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnvim: 0.1.6 -> 0.3.1
Date: Fri, 02 Dec 2022 20:46:41 +0000
Message-ID: <204082.rc1038518685@nixpkgs.nixlore.dev>
In-Reply-To: <204082.patch.87a727696f61@nixpkgs.nixlore.dev>
References: <204082@nixpkgs.nixlore.dev> <204082.patch.87a727696f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204082#discussion_r1038518685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
> @@ -1,37 +1,25 @@
> [...]
>  
> -  cargoSha256 = "0z6hhahxdc6d7nzqvc8jlxn1frsc39va8z5pmwfmmq5z61ahk90z";
> +  cargoHash = "sha256-6OZTHDy6m0+iDIarBh8WspNDm3XpY5XMpfufByhWOu0=";
>  
> -  buildInputs = [ gtk webkitgtk ];
> +  # glib is also a native build inputs for the `glib-compile-resources` command
> +  nativeBuildInputs = [ pkg-config glib ];
> +  buildInputs = [ glib gtk4 ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    glib # for glib-compile-resources
  ];

  buildInputs = [ glib gtk4 ];
```
