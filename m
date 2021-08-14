From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2 -> 8, overhaul tests
Date: Sat, 14 Aug 2021 10:49:51 +0000
Message-ID: <133556.rc688915167@nixpkgs.nixlore.dev>
In-Reply-To: <133556.rc688829928@nixpkgs.nixlore.dev>
References: <133556@nixpkgs.nixlore.dev> <133556.rc688829928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133556#discussion_r688915167
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
> @@ -19,28 +28,52 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    popd
> -  '';
> +        mkdir -p $out/bin
> +        cat > $out/bin/run-tests <<EOF
> +        #! ${stdenv.shell} -e
> +        exec ${python3.interpreter} -I -m unittest discover --start-directory $out/test/simple-memory-corruption
> +        EOF

Yeah guess I can now I've got rid of the fancy nonsense..
