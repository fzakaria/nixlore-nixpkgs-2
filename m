From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Sat, 05 Jun 2021 23:31:00 +0000
Message-ID: <124779.rc646048447@nixpkgs.nixlore.dev>
In-Reply-To: <124779.rc644643757@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev> <124779.rc644643757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#discussion_r646048447
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -44,6 +44,8 @@ let
>      name = "${name}-${version}";
>      inherit version;
>  
> +    nativeBuildInputs = [ gnused ];
> +
>      buildInputs = buildInputs ++ [ erlang rebar3 openssl ] ++ beamDeps;

My understanding is that nativeBuildInputs is to signal that this dependency will only be needed during build. Whereas buildInputs are things that could be needed at runtime as well.
https://discourse.nixos.org/t/use-buildinputs-or-nativebuildinputs-for-nix-shell/8464
