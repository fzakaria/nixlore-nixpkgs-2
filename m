From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:30:27 +0000
Message-ID: <147486.rc757498384@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757498384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      fftw
> +      zeromq
> +      ocl-icd
> +      libccp4
> +      mosflm
> +      pinkIndexer
> +      fdip
> +    ] ++ (if withGui then [ gtk3 gdk-pixbuf ] else [ ]) ++ (if withXgandalf then [ xgandalf ] else [ ]);

```suggestion
    ] ++ lib.optionals withGui [ gtk3 gdk-pixbuf ]
    ++ lib.optionals withXgandalf [ xgandalf ];
```
we have some nice wrapper around this which makes adding things conditional to lists easier.
