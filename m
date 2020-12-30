From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Wed, 30 Dec 2020 22:26:24 +0000
Message-ID: <107440.rc550344288@nixpkgs.nixlore.dev>
In-Reply-To: <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550344288
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,41 @@
> [...]
> +with stdenvNoCC.lib;
> +
> +stdenvNoCC.mkDerivation ({
> +  name = "mix-deps-${name}-${version}";
> +
> +  phases = [ "configurePhase" "downloadPhase" ];
> +
> +  nativeBuildInputs = [ elixir hex cacert ];

I've had some elixir projects cloning git repository, I think it might be a good idea to add it as a dependency
