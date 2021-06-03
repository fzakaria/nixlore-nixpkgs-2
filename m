From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Thu, 03 Jun 2021 09:37:09 +0000
Message-ID: <124779.rc644643757@nixpkgs.nixlore.dev>
In-Reply-To: <124779.patch.59e541936721@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev> <124779.patch.59e541936721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#discussion_r644643757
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

Maybe you want to shift erlang and rebar3 to a nativebuildinput ?
