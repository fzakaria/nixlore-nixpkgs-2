From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Tue, 20 Jul 2021 11:54:49 +0000
Message-ID: <130663.rc673053965@nixpkgs.nixlore.dev>
In-Reply-To: <130663.patch.0708fe494be2@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.patch.0708fe494be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r673053965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -11,14 +11,28 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    ./configure
> +
> +    runHook postConfigure
> +  '';

Isn't this the default?
