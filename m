From: "vsoch" <vsoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Sat, 23 Dec 2023 06:36:01 +0000
Message-ID: <198721.rc1435502988@nixpkgs.nixlore.dev>
In-Reply-To: <198721.rc1016495673@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.rc1016495673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1435502988
X-GitHub-Login: vsoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +# We can't have both mpis being used (is this the right way to do this?)
> +assert (withMpich && !withOpenmpi) || (!withMpich && withOpenmpi) || (!withMpich && !withOpenmpi);
> +
> +stdenv.mkDerivation rec {
> +  pname = "caliper";
> +  version = "2.8.0";
> +
> +  src = fetchurl {

I wasn't sure how this translates, and I don't have my nix setup anymore to test it out, so left as is for now (that I know was working)
