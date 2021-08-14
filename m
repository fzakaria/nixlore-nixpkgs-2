From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sat, 14 Aug 2021 14:25:52 +0000
Message-ID: <130857.rc688936577@nixpkgs.nixlore.dev>
In-Reply-To: <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev> <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#discussion_r688936577
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -11,18 +11,24 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ makeWrapper bashInteractive ];
>  
>    installPhase = ''
>      mkdir -p "$out/share/neo4j"
>      cp -R * "$out/share/neo4j"
>  
>      mkdir -p "$out/bin"
> +    compgen_wrapper="$out/share/neo4j/bin/compgen"

small question.
the mkdir above create `$out/share/neo4j`
is the `bin` subdirectory created as well somehow ?
cat won't create the subdirectory, I think.
