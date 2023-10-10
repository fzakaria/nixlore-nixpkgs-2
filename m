From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 2.6.1
Date: Tue, 10 Oct 2023 04:41:08 +0000
Message-ID: <260133.rc1351434518@nixpkgs.nixlore.dev>
In-Reply-To: <260133.r1666134767@nixpkgs.nixlore.dev>
References: <260133@nixpkgs.nixlore.dev> <260133.r1666134767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260133#discussion_r1351434518
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/tradingview/default.nix b/pkgs/applications/finance/tradingview/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    mkdir $out/bin
> +    makeWrapper $out/tradingview $out/bin/tradingview --prefix LD_LIBRARY_PATH : ${ lib.makeLibraryPath buildInputs }:$out/lib/x86_64-linux-gnu
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "TradingView desktop platform";

From https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

> meta.description must: Not start with the package name.
