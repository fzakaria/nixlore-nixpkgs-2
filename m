From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Sun, 20 Nov 2022 23:04:26 +0000
Message-ID: <200977.rc1027369940@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1027369940
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  # The rust-xcb dependency dynamically generates rust code at build time.
> +  # This derivation uses nixpkgs rust functions that vendor each cargo
> +  # dependency's source code into the READ-ONLY nix store. To avoid the code
> +  # generation step failing, we copy the rust-xcb source out of the nix store
> +  # and make it writeable.
> +  # See: https://github.com/rust-x-bindings/rust-xcb/tree/v0.8.2
> +  patchPhase = ''
> +    chmod +w /build/cargo-vendor-dir

Do not use `/build`. It is different depending on the machine. Use `$NIX_BUILD_TOP`.
