From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: update
Date: Sat, 14 Jan 2023 14:35:14 +0000
Message-ID: <210451.rc1070290517@nixpkgs.nixlore.dev>
In-Reply-To: <210451.rc1068961078@nixpkgs.nixlore.dev>
References: <210451@nixpkgs.nixlore.dev> <210451.rc1068961078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210451#discussion_r1070290517
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xidel/default.nix b/pkgs/tools/text/xidel/default.nix
> @@ -72,20 +80,11 @@ in stdenv.mkDerivation rec {
> [...]
> -    # As of 2021-08-15, all of 37 failed tests are linked with the lack of network access.
>      ./tests/tests.sh
>    '';
>  
> -  doInstallCheck = true;
> -
> -  installCheckPhase = ''
> -    $out/bin/xidel --version | grep "${version}"

Then we should update `version = ...`, even if disabling the test.
