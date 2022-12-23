From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbxplorer: use fetch-deps instead of custom create-deps.sh
Date: Fri, 23 Dec 2022 20:32:55 +0000
Message-ID: <207450.rc1056638078@nixpkgs.nixlore.dev>
In-Reply-To: <207450.rc1056569785@nixpkgs.nixlore.dev>
References: <207450@nixpkgs.nixlore.dev> <207450.rc1056569785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207450#discussion_r1056638078
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/update.sh b/pkgs/applications/blockchains/btcpayserver/update.sh
> @@ -9,4 +9,4 @@ echo "Updating nbxplorer"
>  echo
>  echo "Updating btcpayserver"
>  # Include Razor SDK packages in deps.nix
> -../nbxplorer/util/update-common.sh btcpayserver deps.nix '"/p:Configuration="Altcoins-Release" /p:RazorCompileOnBuild=false'

Please try building again but this time set `altcoinSupport` to `true` in `pkgs/applications/blockchains/btcpayserver/default.nix`.

I am almost sure the build will fail, since you dropped the `Altcoins-Release` flag. The `RazorCompileOnBuild` flag was added in the same commit bf6cac3e7a94de1a5dc0da81899ec489780210a7, so I assume this is also needed when compiling with `altcoinSupport`.
