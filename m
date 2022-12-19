From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.18 -> 1.0.19
Date: Mon, 19 Dec 2022 01:18:15 +0000
Message-ID: <206591.rc1051711368@nixpkgs.nixlore.dev>
In-Reply-To: <206591.rc1051480117@nixpkgs.nixlore.dev>
References: <206591@nixpkgs.nixlore.dev> <206591.rc1051480117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206591#discussion_r1051711368
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tally/default.nix b/pkgs/development/tools/rust/cargo-tally/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -    sha256 = "sha256-BlWPdZb85XaTGV6ZE3XRVKHJyXimfrezhRyqJVmCFMY=";
> +    sha256 = "sha256-TlHb974Dtmz5qW+4L3BE6GQ3SbkwtIrZxE6FpJrgNdY=";
>    };
>  
> -  cargoSha256 = "sha256-1qtlsItLP8MdxebgktzTr3R4Kq+PBIAiHGaikbQ796E=";
> +  cargoSha256 = "sha256-np1rln9tD+J4s410/Pv4/eKAxyzK8qtLoON86JR1T94=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [

@winterqt It’s probably compiler-dependent. Clang and GCC need new stdenvs because they (as far as I can tell) hardcode some paths to the old SDK, and there’s no working around it otherwise. I’ve had similar problems with Rust in the past, but maybe that’s not the case anymore.
