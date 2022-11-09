From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: enable davix and ssl support
Date: Wed, 09 Nov 2022 19:14:51 +0000
Message-ID: <200096.rc1018323010@nixpkgs.nixlore.dev>
In-Reply-To: <200096.rc1016216817@nixpkgs.nixlore.dev>
References: <200096@nixpkgs.nixlore.dev> <200096.rc1016216817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200096#discussion_r1018323010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -66,6 +68,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
>    buildInputs = [
> +    davix

Please do not rely on meta.broken to enable features. Marking a package broken should not change the configuration of other packages. Right now we mostly hardcode the architecture explicitly.
