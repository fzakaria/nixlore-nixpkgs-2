From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nickel,nls}: 1.1.1 -> 1.2.1
Date: Fri, 15 Sep 2023 11:03:35 +0000
Message-ID: <255266.rc1327138930@nixpkgs.nixlore.dev>
In-Reply-To: <255266.patch.d51d392e7caf@nixpkgs.nixlore.dev>
References: <255266@nixpkgs.nixlore.dev> <255266.patch.d51d392e7caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255266#discussion_r1327138930
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nls/default.nix b/pkgs/development/tools/language-servers/nls/default.nix
> @@ -9,13 +9,20 @@ rustPlatform.buildRustPackage {
>  
>    inherit (nickel) src version nativeBuildInputs;
>  
> -  cargoHash = "sha256-UGfc5cr6vl10aCVihOEEZktF8MzT56C9/wSvSQhCiVs=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

These cargo lock files are duplicated. Should I keep them self-standing or reference the `Cargo.lock` file from the nickel package instead?

Tbh `nls` could also be an additional output of `nickel` and then aliased to `pkgs.nls`. It would save some compilation time for sure.
