From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sd_image: fix armv7l build
Date: Tue, 17 Aug 2021 09:38:46 +0000
Message-ID: <134403.rc690204517@nixpkgs.nixlore.dev>
In-Reply-To: <134403.rc690090345@nixpkgs.nixlore.dev>
References: <134403@nixpkgs.nixlore.dev> <134403.rc690090345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134403#discussion_r690204517
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -139,6 +139,8 @@ stdenv.mkDerivation rec {
>      ++ optional (!enablePam) "--without-pam"
>      ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "--bundled-libraries=!asn1_compile,!compile_et"
> +  ] ++ optional stdenv.isAarch32 [
> +    "--jobs 1"

Done
