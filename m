From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 11:45:20 +0000
Message-ID: <104908.rc530972336@nixpkgs.nixlore.dev>
In-Reply-To: <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530972336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    sha256 = "0q9xgl60ryf7qmy5vgzgfry4rvw5j9rb4d1ilxmpjmvm7dd3fm2k";
> +  };
> +
> +  buildInputs = [ gobject-introspection p7zip lhasa mupdf ]
> +    ++ lib.optional (unrarSupport) unrar;
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  propagatedBuildInputs = (with python3Packages; [ pillow pygobject3 pycairo ])
> +    ++ [ gtk3 gdk-pixbuf ];

These two still should not be propagated, only Python dependencies need to be and [soon not even those](https://github.com/NixOS/nixpkgs/pull/102613).
