From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:27:37 +0000
Message-ID: <212328.rc1085577784@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1084924804@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1084924804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085577784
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

Doing `cipd ensure -root $out -ensure-file $ensureFile` creates 2 files and 1 directory. `README`, `update.sh`, and `src`. Turns out we do have to use `$NIX_BUILD_TOP`.
