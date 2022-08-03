From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: add darwin support
Date: Wed, 03 Aug 2022 23:24:49 +0000
Message-ID: <184293.rc937214018@nixpkgs.nixlore.dev>
In-Reply-To: <184293.patch.00f3d67bff6d@nixpkgs.nixlore.dev>
References: <184293@nixpkgs.nixlore.dev> <184293.patch.00f3d67bff6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184293#discussion_r937214018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -90,21 +91,29 @@ stdenv.mkDerivation rec {
> [...]
> +  preCheck =
> +    let
> +      linuxDot0 = lib.optionalString stdenv.isLinux ".0";
> +      darwinDot0 = lib.optionalString stdenv.isDarwin ".0";
> +      extension = stdenv.hostPlatform.extensions.sharedLibrary;
> +    in
> +    ''
> +      # (tracker-store:6194): Tracker-CRITICAL **: 09:34:07.722: Cannot initialize database: Could not open sqlite3 database:'/homeless-shelter/.cache/tracker/meta.db': unable to open database file

```suggestion
      # tests want to create files in ~/.cache/tracker/meta.db
```
