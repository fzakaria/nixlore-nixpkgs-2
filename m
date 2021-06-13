From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sun, 13 Jun 2021 17:52:12 +0000
Message-ID: <108063.rc650557183@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r650557183
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -11,5 +11,12 @@ stdenv.mkDerivation rec {
> [...]
> -  builder = writeScript "${name}-builder" "${mmdoc}/bin/mmdoc nixpkgs $src $out";
> +  phases = [ "buildPhase" ];
> +
> +  buildPhase = ''
> +    cp -r $src source
> +    chmod -R u+w source
> +    cp ${import ./doc-support/lib-functions-docs-cm.nix {}}/*.md source/functions/library/
> +    ${mmdoc}/bin/mmdoc nixpkgs source $out

is `buildInputs = [ mmdoc ];` even necessary when we refer to `mmdoc` by absolute path?
