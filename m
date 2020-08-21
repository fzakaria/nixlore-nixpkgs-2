From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 21 Aug 2020 18:52:49 +0000
Message-ID: <95542.rc474870110@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc474456224@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc474456224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r474870110
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -181,9 +299,11 @@ stdenv.mkDerivation (args // {
>        "CXX_${rust.toRustTarget stdenv.buildPlatform}"="${cxxForBuild}" \
>        "CC_${rust.toRustTarget stdenv.hostPlatform}"="${ccForHost}" \
>        "CXX_${rust.toRustTarget stdenv.hostPlatform}"="${cxxForHost}" \
> -      cargo build \
> +      ${stdenv.lib.optionalString
> +          (targetIsJSON && !dontAddSysroot) "RUSTFLAGS=\"--sysroot ${sysroot} $RUSTFLAGS\" "

Ok. we should mark it as an internal flag.
