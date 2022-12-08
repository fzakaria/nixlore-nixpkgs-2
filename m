From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citations: init at 0.5.1
Date: Thu, 08 Dec 2022 13:00:32 +0000
Message-ID: <202605.rc1043327357@nixpkgs.nixlore.dev>
In-Reply-To: <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
References: <202605@nixpkgs.nixlore.dev> <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202605#discussion_r1043327357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc
> +    wrapGAppsHook
> +    meson
> +  ];
> +
> +  buildInputs =
> +    [ desktop-file-utils glib gtk4 gtksourceview5 libadwaita poppler ];

Tools used at build-time like `desktop-file-utils` should go to `nativeBuildInputs`, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md.

Also could you make the list one dependency per line? It will make diffs nicer to read and easier to check Git blame in the future.
