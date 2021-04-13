From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: 2019.10.17.01 -> 2021.01.12.01
Date: Tue, 13 Apr 2021 16:41:48 +0000
Message-ID: <119247.rc612611158@nixpkgs.nixlore.dev>
In-Reply-To: <119247.rc611859173@nixpkgs.nixlore.dev>
References: <119247@nixpkgs.nixlore.dev> <119247.rc611859173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119247#discussion_r612611158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
> @@ -17,20 +17,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
> -    install -D -m755 buck-out/gen/programs/buck.pex $out/bin/buck
> +    install -D -m755 buck-out/gen/*/programs/buck.pex $out/bin/buck
>      wrapProgram $out/bin/buck \
> -      --prefix PYTHONPATH : $PYTHONPATH \
> -      --prefix PATH : "${lib.makeBinPath [jdk watchman]}"
> +      --prefix PATH : "${lib.makeBinPath [ jdk11 watchman python3 ]}"

They need to be in both, we are building buck with them present. Then buck expects them at runtime
