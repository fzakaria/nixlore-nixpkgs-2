From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 17:47:33 +0000
Message-ID: <244907.rc1483368496@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.bd1badd422ee@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.bd1badd422ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483368496
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot/iso-media.nix b/nixos/tests/boot/iso-media.nix
> @@ -0,0 +1,93 @@
> [...]
> +      inherit system;
> +      modules = [
> +        ../../modules/installer/cd-dvd/installation-cd-minimal.nix
> +        ../../modules/testing/test-instrumentation.nix
> +      ];
> +    }).config.system.build.isoImage;
> +
> +  makeBootTest = name: bootloaders: { config, postTestScript ? "" }:

_"function to a module" anti-pattern_
Why not turn the parameters into options?
