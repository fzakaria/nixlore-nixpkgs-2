From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add a patch to fix emacs easypg
Date: Fri, 11 Aug 2023 08:16:16 +0000
Message-ID: <245479.rc1291038943@nixpkgs.nixlore.dev>
In-Reply-To: <245479.patch.f2475a1f6972@nixpkgs.nixlore.dev>
References: <245479@nixpkgs.nixlore.dev> <245479.patch.f2475a1f6972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245479#discussion_r1291038943
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -35,6 +35,12 @@ stdenv.mkDerivation rec {
> [...]
>      # Patch for DoS vuln from https://seclists.org/oss-sec/2022/q3/27
>      ./v3-0001-Disallow-compressed-signatures-and-certificates.patch
> +    # Patch for emacs easypg https://dev.gnupg.org/T6481
> +    # It's merged to gnupg master so can be removed in the next major version
> +    (fetchpatch {
> +      url = "https://dev.gnupg.org/rG2f872fa68c6576724b9dabee9fb0844266f55d0d?diff=1";
> +      sha256 = "sha256-irxxBBO0MqHaUj0a0qZ8yfhKp4wXRdQErj3eD/ZF66I=";
> +    })

This URL generates patch in a bit unusual way.  The whole file is in there (264K), not just parts around the changes.
