From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 24 Jan 2021 04:28:24 +0000
Message-ID: <100066.rc563235718@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r563235718
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -21,54 +20,40 @@
> [...]
> +assert stdenv.lib.asserts.assertMsg (!(withOCC && withOCE))
> +  "Only one of OCC and OCE may be enabled";
>  let
> -  versionConfig = versions.${baseName};
> -
> -  # oce on aarch64 fails a test
> -  withOCE = oceSupport && !stdenv.isAarch64;
> -  withOCC = (withOCCT && !withOCE) || (oceSupport && stdenv.isAarch64);

it took me quite a long time figuring this out
can you prove that what you used instead is equivalent?
