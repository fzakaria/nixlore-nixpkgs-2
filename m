From: "kubek2k" <kubek2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: fixing x11 and gl disabling
Date: Mon, 22 Mar 2021 07:30:37 +0000
Message-ID: <116295.rc598476986@nixpkgs.nixlore.dev>
In-Reply-To: <116295.rc598356140@nixpkgs.nixlore.dev>
References: <116295@nixpkgs.nixlore.dev> <116295.rc598356140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116295#discussion_r598476986
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -48,9 +48,12 @@ in stdenv.mkDerivation rec {
>    # Use shared libraries to decrease size
>    buildFlags = [ "shared" ];
>  
> -  makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ];
> +  makeFlags = [ "prefix=$(out)" "USE_SYSTEM_LIBS=yes" ]
> +              ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
> +              ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];

@SuperSandro2000 I applied `nixpkgs-fmt` on the whole file.
