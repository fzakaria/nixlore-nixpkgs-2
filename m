From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Thu, 25 Feb 2021 17:01:30 +0000
Message-ID: <114297.rc583005271@nixpkgs.nixlore.dev>
In-Reply-To: <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583005271
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/icon-naming-utils/default.nix b/pkgs/development/tools/misc/icon-naming-utils/default.nix
> @@ -8,14 +8,7 @@ stdenv.mkDerivation rec {
>      sha256 = "071fj2jm5kydlz02ic5sylhmw6h2p3cgrm3gwdfabinqkqcv4jh4";
>    };
>  
> -  buildInputs = [ librsvg ] ++ (with perlPackages; [ perl XMLSimple ]);
> -
> -  postInstall =

I removed the `substituteInPlace` because the shebang is already fixed in the fixup phase.
I assume the hook is picking up the (now right) perl interpreter from the buildInputs.
