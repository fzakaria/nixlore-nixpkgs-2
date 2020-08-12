From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broot: disable (impure) br shell function nag, install bash/zsh/fish files for the br function
Date: Wed, 12 Aug 2020 06:07:44 +0000
Message-ID: <95209.rc469025174@nixpkgs.nixlore.dev>
In-Reply-To: <95209.rc468806428@nixpkgs.nixlore.dev>
References: <95209@nixpkgs.nixlore.dev> <95209.rc468806428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95209#discussion_r469025174
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
> @@ -27,6 +35,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # Do not nag users about installing shell integration, since
> +    # it is impure.
> +    wrapProgram $out/bin/broot \
> +      --set BR_INSTALL no
> +
> +    # Install shell function for bash.
> +    $out/bin/broot --print-shell-function bash > br.bash
> +    install -Dm0555 br.bash $out/etc/profile.d/br.sh

Sounds good, I have added this change.
