From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 20:07:22 +0000
Message-ID: <104908.rc530617416@nixpkgs.nixlore.dev>
In-Reply-To: <104908.rc530610218@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.rc530610218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530617416
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    rev = "cdcb27533dc7ee2ebf7b0a8ab5ba10e61c0b8ff8";
> +    sha256 = "0q9xgl60ryf7qmy5vgzgfry4rvw5j9rb4d1ilxmpjmvm7dd3fm2k";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  propagatedBuildInputs = (with python3Packages; [ pillow pygobject3 pycairo ])
> +    ++ [ gobject-introspection gtk3 gdk-pixbuf ]
> +    ++ [ unrar p7zip lhasa mupdf ];

> The introspection libraries should not need to be propagated.
> And propagating these will not really make these accessible.

Okay, so how do I do it correctly?

```
  buildInputs = [ gobject-introspection p7zip lhasa mupdf ]
    ++ lib.optional (unrarSupport) unrar;
  nativeBuildInputs = [ wrapGAppsHook ];
  propagatedBuildInputs = (with python3Packages; [ pillow pygobject3 pycairo ])
    ++ [ gtk3 gdk-pixbuf ];
```

Is this more correct? I tested it and it seems to work.
