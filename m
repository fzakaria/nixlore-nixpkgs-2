From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Sun, 08 Jan 2023 19:13:27 +0000
Message-ID: <179752.rc1064189290@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc911446044@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc911446044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1064189290
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # optional
> +  # analitza,
> +  # julia_17-bin,
> +  # libqalculate,
> +  # luajit,
> +  # python3,
> +  # R,
> +  # sage,

I do not know how to make it so that they are not linked. I inspected the strings in each of the backend binaries to see if they are linked

- `strings ./result/bin/.cantor_juliaserver-wrapped | rg /nix` contains two references to /nix/store/****-julia-1.8.4/lib
- `strings ./result/bin/.cantor_pythonserver-wrapped | rg /nix` contains a reference to /nix/store/****-python3-3.10.9/lib
- `strings ./result/bin/.cantor_rserver-wrapped | rg /nix | rg R-4.2.2` contains references to /nix/store/****-R-4.2.2/lib

(Note that I am looking at the `.***-wrapped` files due to the wraphook)

Also, for lua, libqalculate and octave,  there are no binaries in /bin.
