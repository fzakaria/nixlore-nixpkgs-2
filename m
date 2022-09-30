From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Fri, 30 Sep 2022 12:58:44 +0000
Message-ID: <193697.rc984565995@nixpkgs.nixlore.dev>
In-Reply-To: <193697.patch.d64475464c19@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev> <193697.patch.d64475464c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#discussion_r984565995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtkflow3/default.nix b/pkgs/development/libraries/libgtkflow3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pkg-config
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    glib
> +    libgflow

It does not look to me like it supports linking gflow from a different package. That would require at least changing these two lines to `dependencencies: [dependency('libgflow')]`:

https://notabug.org/grindhold/libgtkflow/src/11773a2fd02dc6d2d2ca6e9e7fdc349d7b0a0548/libgtkflow3/meson.build#L18-L19

But there are other references to the in-tree directory as well:

https://notabug.org/grindhold/libgtkflow/src/11773a2fd02dc6d2d2ca6e9e7fdc349d7b0a0548/libgtkflow3/meson.build#L27

It is also very weird that they use `custom_target` over [`gnome.generate_gir`](https://mesonbuild.com/Gnome-module.html#gnomegenerate_gir).

So until we manage to make it build with `postPatch = ''rm -r libgflow''`, we probably should not it split like this.

So we either need to patch the code to use external libgflow (similarly like we do with [gssdp here](https://github.com/NixOS/nixpkgs/blob/c1487a18d133ff8c15b674130c618c128ba7b4fe/pkgs/development/libraries/gssdp/standalone-tools.patch)), or give up on perfect split (like we do in [libportal](https://github.com/NixOS/nixpkgs/blob/c1487a18d133ff8c15b674130c618c128ba7b4fe/pkgs/development/libraries/libportal/default.nix), where both `libportal-gtk3` and `libportal-gtk4` duplicate the `libportal` library.)
