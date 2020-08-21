From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 21 Aug 2020 07:11:38 +0000
Message-ID: <95542.rc474455194@nixpkgs.nixlore.dev>
In-Reply-To: <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r474455194
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -26,10 +29,13 @@
> [...]
>  , meta ? {}
> -, target ? null
> +, target ? rust.toRustTarget stdenv.hostPlatform
>  , cargoVendorDir ? null
>  , checkType ? buildType
>  
> +# Only matters if `target` is a JSON file. Toggles whether a custom sysroot is created.
> +, dontAddSysroot ? false

This needs documentation in `nixpkgs/doc/languages-frameworks/rust.section.md`
Also it should explain what the implication of custom sysroot is and when one 
wants to use it ideally with an example.
