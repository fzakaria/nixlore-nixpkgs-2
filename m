From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chntpw: Fix build on macos
Date: Sun, 24 Apr 2022 22:33:47 +0000
Message-ID: <169560.rc857187008@nixpkgs.nixlore.dev>
In-Reply-To: <169560.patch.3ace2795b393@nixpkgs.nixlore.dev>
References: <169560@nixpkgs.nixlore.dev> <169560.patch.3ace2795b393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169560#discussion_r857187008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chntpw/default.nix b/pkgs/tools/security/chntpw/default.nix
> @@ -11,11 +11,47 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
>      ./00-chntpw-build-arch-autodetect.patch
>      ./01-chntpw-install-target.patch
> +    # Import various bug fixes from debian
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/c/chntpw/140201-1/debian/patches/04_get_abs_path";
> +      sha256 = "0sfakwi8vpjwpnknxm8a2cyj1jwazdarrzvwnbhzql1gbxpvnry7";

Please don't generate the URLs with prefetch-url because that misses some cleanup done by fetchpatch. See https://logs.nix.ci/?key=nixos/nixpkgs.169560&attempt_id=901bfdd1-2425-46e0-a2a8-768a5fafede4
