From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Mon, 07 Nov 2022 08:59:48 +0000
Message-ID: <196817.rc1015157850@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1014959125@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1014959125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1015157850
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -21,75 +39,77 @@ let
> [...]
> +    blueprint-compiler
>      meson
>      ninja
>      pkg-config
> -    wrapGAppsHook
> -    gettext
> +    wrapGAppsHook4
> +    gtk4 # gtk4-update-icon-cache

During the install `gtk4-update-icon-cache` is called, so `gtk4` needs to be in `nativeBuildInputs`.
(It wasn't called before due to `strictDeps=false`)
