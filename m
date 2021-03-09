From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.multinomials: 1.5.2 -> 1.5.4
Date: Tue, 09 Mar 2021 13:42:06 +0000
Message-ID: <115427.rc590378171@nixpkgs.nixlore.dev>
In-Reply-To: <115427.rc590355175@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev> <115427.rc590355175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427#discussion_r590378171
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -73,20 +80,28 @@ stdenv.mkDerivation (removeAttrs ({
> [...]
> +})
> +// (optionalAttrs useDune2 {
> +  installPhase = ''
> +    dune install --prefix=$out
> +    mv $out/lib/coq $out/lib/TEMPORARY
> +    mkdir $out/lib/coq/
> +    mv $out/lib/TEMPORARY $out/lib/coq/${coq.coq-version}
> +  '';

Ahah, I guess what was true for `fixupPhase` is also true for `installPhase`. Thanks for the tips!
