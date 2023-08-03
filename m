From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Thu, 03 Aug 2023 07:17:18 +0000
Message-ID: <246568.rc1282755278@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1282141522@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1282141522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1282755278
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sp800-90bEntropyAssessment/default.nix b/pkgs/tools/misc/sp800-90bEntropyAssessment/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  sourceRoot = "source/cpp";
> +
> +  aarch64Flags = lib.optionals stdenv.hostPlatform.isAarch64 [
> +    "ARCH=aarch64"
> +    "CROSS_COMPILE=aarch64-linux-gnu-"
> +  ];
> +
> +  makeFlags = lib.optionalString stdenv.hostPlatform.isAarch64 "${lib.strings.concatStringsSep " " aarch64Flags}";

This is now changed as you suggested.
