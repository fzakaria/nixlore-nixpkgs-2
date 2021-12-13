From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Mon, 13 Dec 2021 22:10:50 +0000
Message-ID: <150548.rc768161301@nixpkgs.nixlore.dev>
In-Reply-To: <150548.patch.9972c89fd04d@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.patch.9972c89fd04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r768161301
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,53 @@
> [...]
> +      sphinx_rtd_theme
> +      breathe
> +      lxml
> +    ]))
> +    doxygen
> +    graphviz
> +
> +    gobject-introspection

This likely needs to be optional on `stdenv.hostPlatform == stdenv.buildPlatform` due to [longstanding issues wrt cross-compiling gobject-introspection](https://github.com/NixOS/nixpkgs/pull/88222).
