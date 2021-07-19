From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bisq-desktop: Nix package improvements
Date: Mon, 19 Jul 2021 13:08:37 +0000
Message-ID: <130511.rc672281365@nixpkgs.nixlore.dev>
In-Reply-To: <130511.rc672280481@nixpkgs.nixlore.dev>
References: <130511@nixpkgs.nixlore.dev> <130511.rc672280481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130511#discussion_r672281365
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -60,16 +47,26 @@ stdenv.mkDerivation rec {
> [...]
> +  buildPhase = ''
> +    # Replace the embedded Tor binary (which is in a Tar achive)
> +    # with one from Nixpkgs.
> +
> +    mkdir -p native/linux/x64/
> +    cp ${bisq-tor} ./tor
> +    ${gnutar}/bin/tar -cJf native/linux/x64/tor.tar.xz tor
> +    ${zip}/bin/zip -r opt/bisq/lib/app/desktop-${version}-all.jar native

Same applies for imagemagick below.
