From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Sat, 08 Oct 2022 07:52:55 +0000
Message-ID: <189718.rc990607335@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc989893367@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc989893367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r990607335
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,6 +10,7 @@
>  , polkit
>  , systemdMinimal
>  , IOKit
> +, polkitSupport ? false
>  }:
>  
>  stdenv.mkDerivation rec {

> or we leave this out entirely which I would prefer since people tend to use pname wherever they find a string matching it.

This is necessary for nix-env -q/nix search not to list (apparently) duplicated packages: https://discourse.nixos.org/t/types-of-package-duplication-in-nix-search/6631/3
