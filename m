From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: backport openssl-3.1 support
Date: Sat, 14 Oct 2023 12:14:47 +0000
Message-ID: <261034.rc1359348507@nixpkgs.nixlore.dev>
In-Reply-To: <261034.patch.4756a3b968d8@nixpkgs.nixlore.dev>
References: <261034@nixpkgs.nixlore.dev> <261034.patch.4756a3b968d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261034#discussion_r1359348507
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ibm-sw-tpm2/default.nix b/pkgs/tools/security/ibm-sw-tpm2/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-PLZC+HGheyPVCwRuX5X0ScIodBX8HnrrS9u4kg28s48=";
>    };
>  
> +  patches = [
> +    # Backport openssl-3.1 gtom development branch.

typo

Could you also list the upstream commit hash this has been cherry-picked from? Or fetchpatch from https://github.com/kgoldman/ibmswtpm2/commit/15501bf4973d334ca9420fa2fb0f0fe1800871e0 for example instead of vendoring the patch (possibly with includes= / excludes= if irrelevant parts conflict)
