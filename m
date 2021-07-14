From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Wed, 14 Jul 2021 08:38:37 +0000
Message-ID: <129962.rc669410237@nixpkgs.nixlore.dev>
In-Reply-To: <129962.rc669229300@nixpkgs.nixlore.dev>
References: <129962@nixpkgs.nixlore.dev> <129962.rc669229300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962#discussion_r669410237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1n2bxg0ignn53c08cp69pj4sdg53kwlqn23rincyjmpr327fdhsy";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ]
> +    ++ lib.optionals buildDocs [ gtk-doc docbook-xsl-nons ];
> +
> +  # python2 is optional but Pidgin does depend on it (and python3 won't be accepted in 2.x)
> +  buildInputs = [ glib ncurses libxml2 python2 ];

Though their hg repo already has some version with python3 (only) support: https://keep.imfreedom.org/libgnt/libgnt/file/default/meson.build#l208
