From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 27 Sep 2022 07:29:23 +0000
Message-ID: <189977.rc980862073@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc980850877@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc980850877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r980862073
X-GitHub-Login: stephank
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

Ah, darn, this is something I'm trying to upstream: https://github.com/apple/swift-driver/pull/1197

I suppose it's not stable until it is merged. I can copy it to nixpkgs, or we can wait a bit? (I'm hoping they'll merge it soon.)
