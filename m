From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:24:20 +0000
Message-ID: <88767.rc429636391@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632720@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429636391
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    gsound
> +    libgudev
> +    json-glib
> +    vala
> +    gobject-introspection
> +  ];
> +
> +  configurePhase = "meson build --prefix=$out";

Are you sure `cmake` is needed? Meson supports it for finding dependencies but typically, `pkg-config` will be sufficient.

What happens if you remove `cmake`? Alternately, if it is really needed, you can use `dontUseCmakeConfigure = true;` to prevent it beating Meson.
