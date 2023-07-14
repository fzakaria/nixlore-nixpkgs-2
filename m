From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add kerberos authentication
Date: Fri, 14 Jul 2023 21:54:12 +0000
Message-ID: <239594.rc1264202807@nixpkgs.nixlore.dev>
In-Reply-To: <239594.rc1261851765@nixpkgs.nixlore.dev>
References: <239594@nixpkgs.nixlore.dev> <239594.rc1261851765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239594#discussion_r1264202807
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -111,6 +112,9 @@ stdenv.mkDerivation rec {
>      # needed for GSETTINGS_SCHEMAS_PATH
>      glib gsettings-desktop-schemas gtk3
>  
> +    # needed for GSSAPI authentication (Kerberos)
> +    libkrb5
> +

In most cases buildInputs are for the compilers, while for this binary package there is no compiler involved, but the deps are directly used to construct rpath.
