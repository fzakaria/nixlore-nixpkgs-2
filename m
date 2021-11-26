From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:29:46 +0000
Message-ID: <147486.rc757498011@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757498011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      pinkIndexer
> +      fdip
> +    ] ++ (if withGui then [ gtk3 gdk-pixbuf ] else [ ]) ++ (if withXgandalf then [ xgandalf ] else [ ]);
> +
> +    # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
> +    # we'd have to do that for every CrystFEL executable (indexamajig, crystfel, partialator). Better to just
> +    # hard-code mosflm's path once.
> +    patchPhase = ''

```suggestion
    postPatch = ''
```
otherwise patches in patches are not applied.
