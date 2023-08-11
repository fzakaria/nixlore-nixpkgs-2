From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Fri, 11 Aug 2023 07:16:00 +0000
Message-ID: <246568.rc1290981649@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1290714324@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1290714324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1290981649
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix b/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-KZQ7kC0PbBkjLEQZIqYakQ91OvCxruhdfUwiRHtno3w=";
> +  };
> +
> +  buildInputs = [ bzip2 libdivsufsort jsoncpp openssl mpfr ];
> +
> +  sourceRoot = "source/cpp";
> +
> +  makeFlags = lib.optionalString stdenv.hostPlatform.isAarch64 "ARCH=aarch64CROSS_COMPILE=aarch64-linux-gnu-";

Thanks for the comment. Don't know how this line got messed up by my editing while force pushing. I have changed now to what you suggested.
But keep in mind what is said in an earlier comment (https://github.com/NixOS/nixpkgs/pull/246568#issuecomment-1662068361). You might also need to apply the commit there, when cross-compiling
