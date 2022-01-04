From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 18:27:23 +0000
Message-ID: <153496.rc778298674@nixpkgs.nixlore.dev>
In-Reply-To: <153496.rc778291605@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev> <153496.rc778291605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#discussion_r778298674
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/obb.nix b/pkgs/development/interpreters/clojure/obb.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "obb";
> +  version = "0.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/babashka/${pname}/releases/download/v${version}/${pname}.tar.gz";
> +    sha256 = "sha256-IgbimykETgUu2ON4OTK6g2oSLvWRnnGV50pJVoiqVk8=";
> +  };

The github release is actually a binary. I suppose I actually should be modifying the derivation to compile from source instead and improve reproducibility.
