From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 23.04.0 -> 23.04.1
Date: Fri, 12 May 2023 09:41:48 +0000
Message-ID: <231421.rc1192151295@nixpkgs.nixlore.dev>
In-Reply-To: <231421.patch.2c85f9ecaa32@nixpkgs.nixlore.dev>
References: <231421@nixpkgs.nixlore.dev> <231421.patch.2c85f9ecaa32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231421#discussion_r1192151295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/angelfish.nix b/pkgs/applications/kde/angelfish.nix
> @@ -20,26 +20,19 @@
> [...]
>    pname = "angelfish";
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      src = srcs.angelfish.src;
>      name = "${pname}-${srcs.angelfish.version}";
> -    sha256 = cargoSha256;
> +    # Fail at build time so this gets caught by nixpkgs-review.
> +    sha256 = if cargoShaForVersion == srcs.angelfish.version then cargoSha256 else lib.fakeHash;

This shouldn't be required since name invalidated the FOD
