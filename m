From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Tue, 29 Jun 2021 16:57:11 +0000
Message-ID: <128540.rc660801741@nixpkgs.nixlore.dev>
In-Reply-To: <128540.rc660537193@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev> <128540.rc660537193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#discussion_r660801741
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -133,6 +137,7 @@ let
>        "-Dbluez5-backend-hsphfpd=${mesonEnable hsphfpdSupport}"
>        "-Dsysconfdir=/etc"
>        "-Dpipewire_confdata_dir=${placeholder "lib"}/share/pipewire"
> +      "-Dsession-managers=${mesonList (lib.optional withMediaSession "media-session")}"

Yeah I'm not sure if/why examples is still necessary? just `session-managers=[x]` should be good enough.

Also uh is there any documentation for what the `-Dx=y` syntax is supposed to be when the meson type is a list? `[]` and `[x,y]` seem to work but
