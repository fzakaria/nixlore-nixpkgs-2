From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sun, 31 Oct 2021 10:11:17 +0000
Message-ID: <142602.rc739787918@nixpkgs.nixlore.dev>
In-Reply-To: <142602.rc739726886@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.rc739726886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r739787918
X-GitHub-Login: Artturin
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

just found out that only pkg-config has to be in depsBuildBuild and "it just works"
