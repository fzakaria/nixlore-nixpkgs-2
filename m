From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Mon, 14 Nov 2022 11:21:29 +0000
Message-ID: <200757.rc1021377743@nixpkgs.nixlore.dev>
In-Reply-To: <200757@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1021377743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -75,6 +75,7 @@ in {
>    airsonic = handleTest ./airsonic.nix {};
>    allTerminfo = handleTest ./all-terminfo.nix {};
>    amazon-init-shell = handleTest ./amazon-init-shell.nix {};
> +  amdvlk = handleTest ./amdvlk.nix {};

This is better but I would still not include these tests in `all-tests.nix` since we include this in release.nix and therefore built them with hydra. Also those tests are not actually nixos vm tests like the others which is a bit confusing.
I have two solutions for that:

Put all those impure tests in `./pkgs/test` or just put them into the package directory along side the `default.nix` (my preference actually).
