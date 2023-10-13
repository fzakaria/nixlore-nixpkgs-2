From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Fri, 13 Oct 2023 18:55:12 +0000
Message-ID: <260887.rc1358702911@nixpkgs.nixlore.dev>
In-Reply-To: <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1358702911
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -97,12 +98,29 @@ stdenv.mkDerivation rec {
> [...]
>      gappsWrapperArgs+=(
> +      # documentation
> +      --prefix XDG_DATA_DIRS : ${finalAttrs.passthru.docs}/share
>        # db drivers location
>        --set GNC_DBD_DIR ${libdbiDrivers}/lib/dbd
>        # gsettings schema location on Nix
> -      --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "${pname}-${version}"}
> +      --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "${finalAttrs.pname}-${finalAttrs.version}"}

Do not parameterize `pname`
```suggestion
      --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "gnucash-${finalAttrs.version}"}
```
