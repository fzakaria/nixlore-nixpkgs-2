From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 27 Sep 2022 07:42:13 +0000
Message-ID: <189977.rc980875661@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc980850877@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc980850877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r980875661
X-GitHub-Login: tjni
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

Patch can be stable if referring to individual commit without the /pull/ part of the URL. For example:

https://github.com/apple/swift-driver/commit/d3ef9cdf4871a58eddec7ff0e28fe611130da3f9.patch

It is better when available to reference the merge commit so that it’ll be associated with a branch, but that commit will always be there even if the PR changes.
