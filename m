From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: pass through meta
Date: Thu, 12 Jan 2023 20:37:27 +0000
Message-ID: <210418.rc1068631013@nixpkgs.nixlore.dev>
In-Reply-To: <210418.patch.022ce17cefd1@nixpkgs.nixlore.dev>
References: <210418@nixpkgs.nixlore.dev> <210418.patch.022ce17cefd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210418#discussion_r1068631013
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -22,13 +22,14 @@ let
> [...]
>    } ''
>      mkdir -p $out/bin
>      makeWrapper ${Agda}/bin/agda $out/bin/agda \
>        --add-flags "--with-compiler=${ghc}/bin/ghc" \
>        --add-flags "--library-file=${library-file}" \
>        --add-flags "--local-interfaces"
> -    makeWrapper ${Agda}/bin/agda-mode $out/bin/agda-mode
> +    ln -s ${Agda}/bin/agda-mode $out/bin/agda-mode

Am I understanding correctly that `makeWrapper` was pointless here because we didn't add any flags?
