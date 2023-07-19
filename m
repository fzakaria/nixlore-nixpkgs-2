From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add support for geolocation databases
Date: Wed, 19 Jul 2023 06:58:47 +0000
Message-ID: <244129.rc1267621663@nixpkgs.nixlore.dev>
In-Reply-To: <244129.patch.c9473da2a02c@nixpkgs.nixlore.dev>
References: <244129@nixpkgs.nixlore.dev> <244129.patch.c9473da2a02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244129#discussion_r1267621663
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
> @@ -37,6 +41,25 @@ buildGoModule rec {
>    # network required
>    doCheck = false;
>  
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 "$GOPATH"/bin/dae $out/bin/dae
> +    install -Dm444 install/dae.service $out/lib/systemd/system/dae.service

Perhaps both the installation of the service and the steps in `postFixup` can be moved to the `postInstall` phase to avoid modifying the `installPhase`. Apart from that, it looks good to me.
