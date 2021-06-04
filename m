From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_15: 1.15.12 -> 1.15.13, go_1_16: 1.16.4 -> 1.16.5
Date: Fri, 04 Jun 2021 04:41:55 +0000
Message-ID: <125597.rc645284474@nixpkgs.nixlore.dev>
In-Reply-To: <125597.patch.cd6a93045ce5@nixpkgs.nixlore.dev>
References: <125597@nixpkgs.nixlore.dev> <125597.patch.cd6a93045ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125597#discussion_r645284474
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
> @@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
>    dontStrip = stdenv.hostPlatform.isDarwin;
>  
>    installPhase = ''
> +    runHook preInstall

`nixpkgs-hammering` will probably flag this a some point, adding them in this PR as they cause a full `go_*` rebuild.

I'll a no-op cleanup and `nixpkgs-fmt` of `go` in a follow up PR after this is merged.
