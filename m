From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:11:15 +0000
Message-ID: <212328.rc1085555321@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1084924804@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1084924804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085555321
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchcipd/builder.sh b/pkgs/build-support/fetchcipd/builder.sh
> @@ -0,0 +1,5 @@
> +source $stdenv/setup
> +
> +cipd ensure -root $NIX_BUILD_TOP -ensure-file $ensureFile
> +mkdir -p $out
> +cp -r $(readlink -e $NIX_BUILD_TOP/src)/* $out

Done, I had issues earlier during my own testing where the `$out` wouldn't exist when being used in the `$src` stage for the `flutter-engine` and this had apparently fixed it. Also `cipd`, doesn't do top-level dotfiles because it creates a directory for each package.
