From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 27 Sep 2022 07:35:01 +0000
Message-ID: <189977.rc980868553@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc980850877@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc980850877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r980868553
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

Oh that's great. Your call. I'm just trying to do a shakedown on Linux. I don't have the compute resources for the full closure of this PR, but as one of the Linux maintainers thought I should make sure that side was covered. Thanks for this huge contribution!
