From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trustedGrub, trustedGrub-for-HP: apply upstream fix for fresh glibc
Date: Sat, 11 Sep 2021 12:18:31 +0000
Message-ID: <137371.rc706606368@nixpkgs.nixlore.dev>
In-Reply-To: <137371.rc706604872@nixpkgs.nixlore.dev>
References: <137371@nixpkgs.nixlore.dev> <137371.rc706604872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137371#discussion_r706606368
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/trusted.nix b/pkgs/tools/misc/grub/trusted.nix
> @@ -81,15 +81,24 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> 
> -  patches = [ ./fix-bash-completion.patch ];
> +  patches = [
> +    ./fix-bash-completion.patch
> +    (fetchpatch {
> +      # glibc-2.26 and above needs '<sys/sysmacros.h>'
> +      url="https://github.com/Rohde-Schwarz/TrustedGRUB2/commit/7a5b301e3adb8e054288518a325135a1883c1c6c.patch";

Applied. Thank you!
