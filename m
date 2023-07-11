From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memorado: init at 0.3
Date: Tue, 11 Jul 2023 12:05:44 +0000
Message-ID: <242804.rc1259637714@nixpkgs.nixlore.dev>
In-Reply-To: <242804@nixpkgs.nixlore.dev>
References: <242804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242804#discussion_r1259637714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
> @@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
>      sassc
>      vala
>      gobject-introspection
> +    appstream

This should go to `buildInputs` since it is meant to be used at runtime for about dialog. But we will need to check what effect this has on closure size and possibly try to make a slimmer libappstream package.
