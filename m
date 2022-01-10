From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_2: add support for aarch64-darwin
Date: Mon, 10 Jan 2022 05:12:15 +0000
Message-ID: <154194.rc780895730@nixpkgs.nixlore.dev>
In-Reply-To: <154194.rc780891840@nixpkgs.nixlore.dev>
References: <154194@nixpkgs.nixlore.dev> <154194.rc780891840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154194#discussion_r780895730
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -238,10 +250,8 @@ rec {
> [...]
>      sha256 = "sha256-nyOXhsutVBRdtJlJHe2dALl//BUXD1JeeQPgHU4SwiU=";
> -    binary = crystal_1_1;
> +    binary = if isAarch64Darwin then binaryCrystal_1_2 else crystal_1_1;
>    };
>  
>    crystal = crystal_1_2;
> -
> -  crystal2nix = callPackage ./crystal2nix.nix { };

It's intentional, since it's wrong and I assume it was just never removed when the file it's pointing to was. Do you want me to split it into a separate commit or PR?
