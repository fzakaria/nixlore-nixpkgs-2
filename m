From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Mon, 31 Oct 2022 20:35:15 +0000
Message-ID: <198093.rc1009847973@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1009847973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,77 +1,107 @@
> [...]
> +      xorg.libXcomposite.dev
> +      xorg.libXext
> +      xorg.libXext.dev
> +    ]
> +    ++ optional usempi [
> +      mpi
> +    ]
> +  );

```suggestion

  propagatedNativeBuildInputs = [
    readline
  ] ++ lib.optional useiv [
    xorg.libX11
    xorg.libX11.dev
    xorg.libXcomposite
    xorg.libXcomposite.dev
    xorg.libXext
    xorg.libXext.dev
  ] ++ lib.optional usempi [
    mpi
  ];

```
Those are most likely all buildInputs
