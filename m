From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: don't add superfluous inputs
Date: Sun, 23 Apr 2023 17:31:36 +0000
Message-ID: <227825.rc1174616902@nixpkgs.nixlore.dev>
In-Reply-To: <227825.patch.2252a4ee9a38@nixpkgs.nixlore.dev>
References: <227825@nixpkgs.nixlore.dev> <227825.patch.2252a4ee9a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227825#discussion_r1174616902
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -17,24 +16,15 @@ makeSetupHook {
> [...]
> -    # TODO: remove this, packages should depend on GTK explicitly.
> -    gtk3
> -
> -    librsvg
>    ];
>  
>    # depsTargetTargetPropagated will essentially be buildInputs when wrapGAppsHook is placed into nativeBuildInputs
> -  # the librsvg and gtk3 above should be removed but kept to not break anything that implicitly depended on its binaries

The librsvg removal refers to being moved to `depsTargetTargetPropagated`. It still might be needed for rendering SVG icons with gdk-pixbuf. **Edit:** Never mind, you are keeping it below.
