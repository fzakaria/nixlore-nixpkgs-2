From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [staging-next] Fix meson builds
Date: Sat, 22 Jan 2022 19:15:18 +0000
Message-ID: <156192.rc790175840@nixpkgs.nixlore.dev>
In-Reply-To: <156192.rc790174827@nixpkgs.nixlore.dev>
References: <156192@nixpkgs.nixlore.dev> <156192.rc790174827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192#discussion_r790175840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpc/default.nix b/pkgs/applications/audio/mpc/default.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-2FjYBfak0IjibuU+CNQ0y9Ei8hTZhynS/BK2DNerhVw=";
>    };
>  
> +  patches = [
> +    # fix the build with meson 0.60 (https://github.com/MusicPlayerDaemon/mpc/pull/76)
> +    (fetchpatch {
> +      url = "https://github.com/MusicPlayerDaemon/mpc/commit/b656ca4b6c2a0d5b6cebd7f7daa679352f664e0e.patch";
> +      sha256 = "1wi6lb5j06413l90w744gv3k1kv2w74ywswzfj1d5m1m268iqamy";

> Sorry, how do I get the hash then?

plug in lib.fakeSha256, try to build the package and get the right hash from the error message
