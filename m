From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: init at 1.2.0
Date: Sat, 05 Jun 2021 18:02:24 +0000
Message-ID: <125648.rc646018801@nixpkgs.nixlore.dev>
In-Reply-To: <125648.patch.73d03b1ae128@nixpkgs.nixlore.dev>
References: <125648@nixpkgs.nixlore.dev> <125648.patch.73d03b1ae128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125648#discussion_r646018801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # SDK contains libraries and build-system to develop projects for RP2040 chip
> +  # We only need to compile pioasm binary
> +  configurePhase = ''
> +    runHook preConfigure
> +    cd tools/pioasm
> +    cmake .
> +    runHook postConfigure
> +  '';

Could we set sourceRoot instead? I don't feel comfy just running cmake without the wrapper.
