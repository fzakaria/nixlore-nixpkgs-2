From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sat, 14 Aug 2021 19:27:15 +0000
Message-ID: <130857.rc688983002@nixpkgs.nixlore.dev>
In-Reply-To: <130857.rc688936629@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev> <130857.rc688936629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#discussion_r688983002
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -11,18 +11,24 @@ stdenv.mkDerivation rec {
> [...]
> 
>    installPhase = ''
>      mkdir -p "$out/share/neo4j"
>      cp -R * "$out/share/neo4j"
> 
>      mkdir -p "$out/bin"
> +    compgen_wrapper="$out/share/neo4j/bin/compgen"
> +    cat << _EOF_ > $compgen_wrapper

I'm used to having file redirects being at the end of the line and didn't even think about it. But think your way is clearer. Made the change.
