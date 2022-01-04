From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 14:46:01 +0000
Message-ID: <153426.rc778136560@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778136560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -100,6 +101,15 @@ let
>        ./0090-pipewire-config-template-paths.patch
>        # Place SPA data files in lib output to avoid dependency cycles
>        ./0095-spa-data-dir.patch
> +      # Fix attempt to put system service units into pkgs.systemd.
> +      (fetchurl {

You need to use `fetchpatch` to clean up the patch since Git forges sometimes change the metadata. Keep in mind that the hash will need to be changed (though you might not be told by Nix due to the FOD hash now existing in your store).
