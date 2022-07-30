From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Sat, 30 Jul 2022 16:27:18 +0000
Message-ID: <181948.rc933854927@nixpkgs.nixlore.dev>
In-Reply-To: <181948.rc933808996@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.rc933808996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r933854927
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +  buildType = if withDebug then "DebugRelease" else "Release";
> +in stdenv.mkDerivation rec {
> +  pname = "dealii";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/dealii/dealii/releases/download/v${version}/dealii-${version}.tar.gz";

I've read that `fetchzip` is now recommended instead of `fetchFrom*` for caching reasons. I'll change it then.
