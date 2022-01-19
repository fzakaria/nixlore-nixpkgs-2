From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: use LINKTYPE=static when building statically
Date: Wed, 19 Jan 2022 13:30:22 +0000
Message-ID: <155487.rc787745236@nixpkgs.nixlore.dev>
In-Reply-To: <155487.patch.fe31e3e2bd40@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev> <155487.patch.fe31e3e2bd40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487#discussion_r787745236
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -17,6 +17,8 @@ toPerlModule(stdenv.mkDerivation (
>  
>      checkTarget = "test";
>  
> +    LINKTYPE = if stdenv.targetPlatform.isStatic then "static" else "dynamic";

Worth a note in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/perl.section.md
