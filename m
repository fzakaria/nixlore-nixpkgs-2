From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Fri, 17 Feb 2023 19:05:01 +0000
Message-ID: <216422.rc1110227734@nixpkgs.nixlore.dev>
In-Reply-To: <216422.patch.fecd55f794b7@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev> <216422.patch.fecd55f794b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#discussion_r1110227734
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -20,15 +20,16 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
> +  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config ];
>  
>    buildInputs = [
>      boost180
>      db62
>      libevent
>      libsodium
> +    tl-expected

@teor2345 I just noticed... `tl-expected` is _only_ a header file. As such, it is a build time dependency, not a runtime dependency. Would it be more appropriate to list it as a `nativeBuildInput` rather than a `buildInput`?
