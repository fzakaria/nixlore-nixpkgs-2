From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: add darwin support
Date: Thu, 04 Aug 2022 01:32:27 +0000
Message-ID: <184293.rc937271048@nixpkgs.nixlore.dev>
In-Reply-To: <184293.rc937214189@nixpkgs.nixlore.dev>
References: <184293@nixpkgs.nixlore.dev> <184293.rc937214189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184293#discussion_r937271048
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -90,21 +91,29 @@ stdenv.mkDerivation rec {
> [...]
> +      extension = stdenv.hostPlatform.extensions.sharedLibrary;
> +    in
> +    ''
> +      # (tracker-store:6194): Tracker-CRITICAL **: 09:34:07.722: Cannot initialize database: Could not open sqlite3 database:'/homeless-shelter/.cache/tracker/meta.db': unable to open database file
> +      export HOME=$(mktemp -d)
> +
> +      # Our gobject-introspection patches make the shared library paths absolute
> +      # in the GIR files. When running functional tests, the library is not yet installed,

Nope, that is only for `buildPythonPackage`, which uses the `checkPhase` name for `installCheckPhase`:

https://github.com/NixOS/nixpkgs/blob/23e0738cf3fafb70443e415c689be3501b43658d/pkgs/stdenv/generic/setup.sh#L1361-L1362
https://github.com/NixOS/nixpkgs/blob/23e0738cf3fafb70443e415c689be3501b43658d/pkgs/development/interpreters/python/mk-python-derivation.nix#L188
