From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: don't add superfluous inputs
Date: Sun, 23 Apr 2023 17:51:17 +0000
Message-ID: <227825.rc1174619445@nixpkgs.nixlore.dev>
In-Reply-To: <227825.patch.2252a4ee9a38@nixpkgs.nixlore.dev>
References: <227825@nixpkgs.nixlore.dev> <227825.patch.2252a4ee9a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227825#discussion_r1174619445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eartag/default.nix b/pkgs/applications/audio/eartag/default.nix
> @@ -45,7 +45,7 @@ python3Packages.buildPythonApplication rec {
>      pkg-config
>      gettext
>      gobject-introspection
> -    wrapGAppsHook4
> +    wrapGAppsHook
>    ] ++ lib.optional stdenv.isDarwin gtk4; # for gtk4-update-icon-cache

This will need to be made unconditional.
