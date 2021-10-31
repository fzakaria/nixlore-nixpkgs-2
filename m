From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sun, 31 Oct 2021 14:19:34 +0000
Message-ID: <142602.rc739817576@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.a57efdec05bd@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.a57efdec05bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r739817576
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
> @@ -27,15 +28,24 @@ stdenv.mkDerivation rec {
> [...]
>      libxslt
>      docbook-xsl-ns
> +    glib # for glib-mkenums needed during the build
> +  ] ++ lib.optionals withIntrospection [
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = lib.optionals withIntrospection [

Why in `buildInputs`?
