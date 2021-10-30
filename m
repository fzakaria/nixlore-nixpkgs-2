From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sat, 30 Oct 2021 22:54:40 +0000
Message-ID: <142602.rc739726886@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.bf05ab56cfd9@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.bf05ab56cfd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r739726886
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -58,7 +62,18 @@ stdenv.mkDerivation rec {
> [...]
> +    fixDarwinDylibNames
> +  ] ++ lib.optionals withIntrospection [
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [
> +    python3
> +    gi-docgen

Why is this in `buildInputs`? Same with g-i.
