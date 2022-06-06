From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Mon, 06 Jun 2022 12:56:10 +0000
Message-ID: <173613.rc890120266@nixpkgs.nixlore.dev>
In-Reply-To: <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r890120266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -1,30 +1,53 @@
> [...]
> +    # Fixes crash while browsing the store.
> +    (fetchpatch {
> +      name = "itch.patch";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/itch.patch?h=itch-bin&id=0b181454567029141749f870880b10093216e133";
> +      sha256 = "sha256-gmLL/BMondSflERm0z+DuGDP56JhDXiyxEwLUavTD8Q=";
> +    })
> +  ];
> +  itch-setup = fetchzip {

```suggestion
  };

  patches = [
    # Fixes crash while browsing the store.
    (fetchpatch {
      name = "itch.patch";
      url = "https://aur.archlinux.org/cgit/aur.git/plain/itch.patch?h=itch-bin&id=0b181454567029141749f870880b10093216e133";
      sha256 = "sha256-gmLL/BMondSflERm0z+DuGDP56JhDXiyxEwLUavTD8Q=";
    })
  ];

  itch-setup = fetchzip {
```
