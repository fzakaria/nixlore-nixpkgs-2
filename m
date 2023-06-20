From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Tue, 20 Jun 2023 12:57:23 +0000
Message-ID: <229210.rc1235228837@nixpkgs.nixlore.dev>
In-Reply-To: <229210.rc1235093359@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.rc1235093359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1235228837
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>    cargoHash = "sha256-C7DKwEMYdypfItflMOL7rjbAdXDRsXDNoPlc9j6aBRA=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [
> -    darwin.apple_sdk_11_0.frameworks.AppKit
> +    darwin.apple_sdk_11_1.frameworks.AppKit

I think it would be fine to expose only major SDK versions. It seems very unlikely someone would need to be that specific. I wouldn’t expose an `apple_sdk_new` though or anything like that. I’d like the SDKs to be versioned and referenced like other packages with multiple versions are in nixpkgs.
