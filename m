From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Fri, 22 Oct 2021 23:45:23 +0000
Message-ID: <142602.rc734892319@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.bf05ab56cfd9@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.bf05ab56cfd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r734892319
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
>      ./installed-tests-path.patch
>    ];
>  
> +
> +  # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
> +  strictDeps = true;

diffoscope of `nix build ".#gdk-pixbuf"` and `nix build "nixpkgs#gdk-pixbuf" -o result1`
https://gist.github.com/Artturin/a54eb19902d8a943e92813e992a4ad59
