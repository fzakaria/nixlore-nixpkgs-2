From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Tue, 11 Apr 2023 22:56:44 +0000
Message-ID: <220853.rc1163406924@nixpkgs.nixlore.dev>
In-Reply-To: <220853.patch.95d7e8ce595f@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.patch.95d7e8ce595f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1163406924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine-nine-standalone/nine.nix b/pkgs/applications/emulators/wine-nine-standalone/nine.nix
> @@ -0,0 +1,56 @@
> [...]
> +    meson
> +    ninja
> +    (if stdenv.is32bit then wine else wine64)
> +  ];
> +  buildInputs = [ libGL libdrm mesa.driversdev xorg.libX11 ];
> +
> +  preConfigure = ''
> +    ./bootstrap.sh --distro nixos

```suggestion
    ./bootstrap.sh --distro nixpkgs
```
technically, not sure if that is some magic value
