From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add kerberos authentication
Date: Thu, 13 Jul 2023 00:41:05 +0000
Message-ID: <239594.rc1261851765@nixpkgs.nixlore.dev>
In-Reply-To: <239594.patch.9115395261bf@nixpkgs.nixlore.dev>
References: <239594@nixpkgs.nixlore.dev> <239594.patch.9115395261bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239594#discussion_r1261851765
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

Adding it to `deps` should already be sufficient, no need for adding to `buildInputs`. Apart from this LGTM.
