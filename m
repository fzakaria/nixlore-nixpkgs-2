From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Mon, 10 Jan 2022 12:21:19 +0000
Message-ID: <152518.rc781143958@nixpkgs.nixlore.dev>
In-Reply-To: <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781143958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +      --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "${pname}-${version}"}  # specify where nix puts the gnome settings schemas
> +    )
> +  '';
> +
> +  /*
> +  wrapGAppsHook will naively wrap the cli utils which need Perl wrapping, so turning off wrapGAppsHook.
> +  Keeping it as an input allows lots of useful magic, though.
> +  */

```suggestion
  # wrapGAppsHook will wrap all binaries including the cli utils which need Perl wrapping
```
