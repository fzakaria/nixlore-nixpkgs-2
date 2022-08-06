From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.perl: fix build
Date: Sat, 06 Aug 2022 01:26:22 +0000
Message-ID: <138553.rc939463455@nixpkgs.nixlore.dev>
In-Reply-To: <138553.patch.881ba67f837a@nixpkgs.nixlore.dev>
References: <138553@nixpkgs.nixlore.dev> <138553.patch.881ba67f837a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138553#discussion_r939463455
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -71,13 +78,14 @@ let
>        ++ [
>          "-Uinstallusrbinperl"
>          "-Dinstallstyle=lib/perl5"
> -        "-Duseshrplib"
> +      ] ++ lib.optional (!crossCompiling) "-Duseshrplib" ++ [

why not `!stdenv.hostPlatform.isStatic`?
