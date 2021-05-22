From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eid-mw: 4.4.27 -> 5.0.21
Date: Sat, 22 May 2021 11:49:24 +0000
Message-ID: <122247.rc637394019@nixpkgs.nixlore.dev>
In-Reply-To: <122247.rc637385916@nixpkgs.nixlore.dev>
References: <122247@nixpkgs.nixlore.dev> <122247.rc637385916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122247#discussion_r637394019
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
> @@ -27,30 +40,30 @@ stdenv.mkDerivation rec {
>      export SSL_PREFIX=$(realpath openssl)
>      substituteInPlace plugins_tools/eid-viewer/Makefile.in \
>        --replace "c_rehash" "openssl rehash"
> -    '';
> +  '';
> +  # pinentry uses hardcoded `/usr/bin/pinentry`, so use the built-in (uglier) dialogs for pinentry.

As mentioned in chat, I don't really know what pinentry flavor to select. The gnupg pinentry flavor only selects it for gpg-agent by adding an argument to an exec line in a systemd service. It might make sense to introduce a nixos module that selects a pinentry flavor and links it to `/run/current-system/sw/bin/pinentry`, but that seems out-of-scope for this PR and also doesn't fix anything for non-NixOS users.
