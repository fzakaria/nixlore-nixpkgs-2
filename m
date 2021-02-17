From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos: reduce build time dependency graph
Date: Wed, 17 Feb 2021 09:01:21 +0000
Message-ID: <113378.rc577433966@nixpkgs.nixlore.dev>
In-Reply-To: <113378.patch.d03a9c48fba6@nixpkgs.nixlore.dev>
References: <113378@nixpkgs.nixlore.dev> <113378.patch.d03a9c48fba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113378#discussion_r577433966
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/kimg/default.nix b/pkgs/development/tools/knightos/kimg/default.nix
> @@ -11,7 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "040782k3rh2a5mhbfgr9gnbfis0wgxvi27vhfn7l35vrr12sw1l3";
>    };
>  
> -  nativeBuildInputs = [ cmake asciidoc ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ cmake libxslt.bin asciidoc ];

Formatting nitpick: it would be nice to have a blank line between `strictDeps` and `nativeBuildInputs`. Also, it's nicer to sort the dependencies alphabetically in `.*[bB]uildInputs`.
