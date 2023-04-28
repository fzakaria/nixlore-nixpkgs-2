From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Fri, 28 Apr 2023 14:18:28 +0000
Message-ID: <227383.rc1180473003@nixpkgs.nixlore.dev>
In-Reply-To: <227383.rc1180400503@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev> <227383.rc1180400503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#discussion_r1180473003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation {
>    inherit patches;
>  
>    strictDeps = true;
> +  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.24") [ autoreconfHook ];

I don't think it's economical in this case.  Lots of other riscv breakages can be introduced and not found until built for riscv.
