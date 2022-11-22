From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Tue, 22 Nov 2022 19:46:33 +0000
Message-ID: <200977.rc1029757028@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1029757028
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  # See: https://github.com/rust-x-bindings/rust-xcb/tree/v0.8.2
> +  patchPhase = ''
> +    chmod +w "$NIX_BUILD_TOP/cargo-vendor-dir"
> +    mkdir -p "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite"
> +    cp -r "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2/." "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite"
> +    unlink "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> +    mv "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite" "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> +    chmod -R +w "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2/"

why do you need the copy step, and not only the recursive chmod?
