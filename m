From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Wed, 23 Aug 2023 14:52:19 +0000
Message-ID: <246568.rc1303143976@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1303051543@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1303051543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1303143976
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix b/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-KZQ7kC0PbBkjLEQZIqYakQ91OvCxruhdfUwiRHtno3w=";
> +  };
> +
> +  buildInputs = [ bzip2 libdivsufsort jsoncpp openssl mpfr ];
> +
> +  sourceRoot = "source/cpp";
> +
> +  makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [

When i comment out the makeFlags then the cross-compilation with `nix-build -A pkgsCross.aarch64-multiplatform.SP800-90B_EntropyAssessment` does fail. So for usage on aarch64-linux we would still those.
