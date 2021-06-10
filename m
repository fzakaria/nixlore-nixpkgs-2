From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workstyle: 0.2.1 -> unstable-2021-05-09
Date: Thu, 10 Jun 2021 21:19:50 +0000
Message-ID: <121628.rc649540049@nixpkgs.nixlore.dev>
In-Reply-To: <121628.patch.9c64ca691217@nixpkgs.nixlore.dev>
References: <121628@nixpkgs.nixlore.dev> <121628.patch.9c64ca691217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121628#discussion_r649540049
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
> @@ -14,7 +14,11 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "0f4hwf236823qmqy31fczjb1hf3fvvac3x79jz2l7li55r6fd8hn";
>    };
>  
> -  cargoSha256 = "1hy68wvsxncsy4yx4biigfvwyq18c7yp1g543c6nca15cdzs1c54";
> +  # Latest rust release causes runtime crash, PR is pending:
> +  # https://github.com/pierrechevalier83/workstyle/pull/12

this is merged; can we switch to use a commit from upstream without a patch?

It looks like their `Cargo.toml` still specifies `version = "0.2.1"`; not sure if `-p0` or `unstable-...` is the proper convention here.
