From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 27 Sep 2022 07:18:03 +0000
Message-ID: <189977.rc980850877@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.7d559a3cb382@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.7d559a3cb382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r980850877
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swift-driver/default.nix b/pkgs/development/compilers/swift/swift-driver/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  patches = [
> +    ./patches/nix-resource-root.patch
> +    ./patches/disable-catalyst.patch
> +    ./patches/linux-fix-linking.patch
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/apple/swift-driver/pull/1197.patch";
> +      hash = "sha256-eVBaKN6uzj48ZnHtwGV0k5ChKjak1tDCyE+wTdyGq2c=";

This patch has a different SHA now:

> `specified: sha256-eVBaKN6uzj48ZnHtwGV0k5ChKjak1tDCyE+wTdyGq2c=`
> `got:          sha256-NeYu7Ex2F5AgclSP5Y7z507ZxdVMC9XPUlkY64nJIG4=`

Are were sure that this asset is stable?
