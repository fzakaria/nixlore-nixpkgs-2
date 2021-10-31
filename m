From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sun, 31 Oct 2021 14:14:14 +0000
Message-ID: <142602.rc739816890@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.bf05ab56cfd9@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.bf05ab56cfd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r739816890
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -43,13 +44,17 @@ stdenv.mkDerivation rec {
>      ./installed-tests-path.patch
>    ];
>  
> +  # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
> +  strictDeps = true;
> +
> +  depsBuildBuild = [ pkg-config ];

Could you please keep the dep-per-line in files that use it?
