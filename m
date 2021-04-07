From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unstable-2020-11-22 -> 20210407-nightly
Date: Wed, 07 Apr 2021 22:33:46 +0000
Message-ID: <118712.rc609112693@nixpkgs.nixlore.dev>
In-Reply-To: <118712.patch.1618465939a9@nixpkgs.nixlore.dev>
References: <118712@nixpkgs.nixlore.dev> <118712.patch.1618465939a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118712#discussion_r609112693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -77,21 +81,19 @@ rustPlatform.buildRustPackage {
>  
>    buildInputs = runtimeDeps;
>  
> -  installPhase = "" + lib.optionalString stdenv.isLinux ''
> +  cargoBuildFlags = [ "--features resolver" ];
> +

We should test if we can drop that again or it is now required.
