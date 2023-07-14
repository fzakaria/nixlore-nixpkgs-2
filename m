From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add kerberos authentication
Date: Fri, 14 Jul 2023 17:31:47 +0000
Message-ID: <239594.rc1263976380@nixpkgs.nixlore.dev>
In-Reply-To: <239594.rc1261851765@nixpkgs.nixlore.dev>
References: <239594@nixpkgs.nixlore.dev> <239594.rc1261851765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239594#discussion_r1263976380
X-GitHub-Login: Feyorsh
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

Tested and fixed it, although as a Nix noob I'm not sure what the role of `buildInputs` are if not for runtime dependencies (it looks like that's what `rpath` does in this context). In this context, are `buildInputs` just for making environment variables known to Brave?
