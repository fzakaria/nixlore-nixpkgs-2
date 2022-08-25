From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver on darwin: patch library loading, run more tests
Date: Thu, 25 Aug 2022 05:42:06 +0000
Message-ID: <188194.rc954522592@nixpkgs.nixlore.dev>
In-Reply-To: <188194.rc954337385@nixpkgs.nixlore.dev>
References: <188194@nixpkgs.nixlore.dev> <188194.rc954337385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188194#discussion_r954522592
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -26,6 +27,16 @@ unwrapped = stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-config-tests-on-darwin.patch";
> +      url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/48ad9d436cf80f58c107774c313a561d852148a0.diff";
> +      sha256 = "CEX1XkeYLUSe31xUhNdMRMl1VUXtKFCs5noNJaqL5x0=";
> +    })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

Yes, that was the plan, after these OfBorg experiments end.
