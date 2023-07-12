From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-102-unwrapped: drop
Date: Wed, 12 Jul 2023 01:14:57 +0000
Message-ID: <242865.rc1260445816@nixpkgs.nixlore.dev>
In-Reply-To: <242865.patch.63c16eecdc26@nixpkgs.nixlore.dev>
References: <242865@nixpkgs.nixlore.dev> <242865.patch.63c16eecdc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242865#discussion_r1260445816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
> @@ -191,9 +191,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>    passthru.tests = lib.optionalAttrs (lib.versionOlder version nss_latest.version) {
> -    inherit (nixosTests) firefox-esr-102;
> +    inherit (nixosTests) firefox-esr-115;
>    } // lib.optionalAttrs (lib.versionAtLeast version nss_latest.version) {
> -    inherit (nixosTests) firefox firefox-esr-115;
> +    inherit (nixosTests) firefox;
>    };

This construct is only true after 3.90 hits master.
