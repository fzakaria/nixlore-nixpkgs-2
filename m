From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix non-meson cross builds
Date: Sun, 07 Aug 2022 20:26:52 +0000
Message-ID: <185097.rc939718437@nixpkgs.nixlore.dev>
In-Reply-To: <185097.r1064465429@nixpkgs.nixlore.dev>
References: <185097@nixpkgs.nixlore.dev> <185097.r1064465429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185097#discussion_r939718437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -59,6 +59,8 @@ stdenv.mkDerivation rec {
>      gobject-introspection
>      python3
>      makeWrapper
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [

We should really push this in a treewide change but thats a topic for another PR.
